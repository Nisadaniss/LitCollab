package com.litcollab.pdfservice.firestore;

import com.google.api.core.ApiFuture;
import com.google.cloud.Timestamp;
import com.google.cloud.firestore.DocumentReference;
import com.google.cloud.firestore.DocumentSnapshot;
import com.google.cloud.firestore.Firestore;
import com.google.cloud.firestore.Query;
import com.google.cloud.firestore.QueryDocumentSnapshot;
import com.google.cloud.firestore.QuerySnapshot;
import com.google.cloud.firestore.Transaction;
import com.litcollab.pdfservice.api.PdfApiException;
import com.litcollab.pdfservice.pdf.ValidatedPdf;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Repository;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutionException;

@Repository
public class FirestorePdfRepository {
    private static final String PDF_FILES = "private_pdfs";
    private static final String WORKSPACE_ARTICLES = "workspace_articles";
    private static final String MEMBERS = "workspace_members";
    private static final String SUBSCRIPTIONS = "subscriptions";
    private static final int FREE_ACTIVE_PDF_LIMIT = 4;

    private final Firestore firestore;

    public FirestorePdfRepository(Firestore firestore) {
        this.firestore = firestore;
    }

    public UploadReservation reserve(String uid, String workspaceId, ValidatedPdf pdf) {
        String fileId = fileId(uid, pdf.sha256());
        DocumentReference fileRef = firestore.collection(PDF_FILES).document(fileId);
        return transact(transaction -> {
            requireCanWrite(transaction, workspaceId, uid);
            DocumentSnapshot existing = await(transaction.get(fileRef));
            if (existing.exists()) {
                StoredPdf stored = toStoredPdf(existing);
                if ("READY".equals(stored.status())) {
                    addWorkspaceReference(transaction, workspaceId, uid, stored);
                    return new UploadReservation(fileId, true, stored);
                }
                throw new PdfApiException(HttpStatus.CONFLICT, "This PDF upload is already in progress.");
            }

            DocumentSnapshot subscription = await(transaction.get(
                    firestore.collection(SUBSCRIPTIONS).document(uid)));
            String plan = subscription.exists() ? stringValue(subscription.get("plan"), "free") : "free";
            if (!"premium".equalsIgnoreCase(plan)) {
                Query activeFiles = firestore.collection(PDF_FILES)
                        .whereEqualTo("ownerUid", uid)
                        .whereIn("status", List.of("UPLOADING", "READY"));
                int count = await(transaction.get(activeFiles)).size();
                if (count >= FREE_ACTIVE_PDF_LIMIT) {
                    throw new PdfApiException(HttpStatus.TOO_MANY_REQUESTS,
                            "Free accounts can keep up to 4 distinct active PDFs.");
                }
            }

            Map<String, Object> values = new HashMap<>();
            values.put("fileId", fileId);
            values.put("ownerUid", uid);
            values.put("sha256", pdf.sha256());
            values.put("sizeBytes", pdf.sizeBytes());
            values.put("pageCount", pdf.pageCount());
            values.put("displayName", pdf.displayName());
            values.put("status", "UPLOADING");
            values.put("createdAt", Timestamp.now());
            transaction.set(fileRef, values);
            return new UploadReservation(fileId, false, null);
        });
    }

    public StoredPdf completeUpload(String uid, String workspaceId, String fileId) {
        DocumentReference fileRef = firestore.collection(PDF_FILES).document(fileId);
        return transact(transaction -> {
            requireCanWrite(transaction, workspaceId, uid);
            DocumentSnapshot snapshot = await(transaction.get(fileRef));
            if (!snapshot.exists() || !uid.equals(snapshot.getString("ownerUid"))) {
                throw new PdfApiException(HttpStatus.NOT_FOUND, "PDF upload reservation was not found.");
            }
            if (!"UPLOADING".equals(snapshot.getString("status"))) {
                throw new PdfApiException(HttpStatus.CONFLICT, "PDF upload is not pending.");
            }
            StoredPdf stored = toStoredPdf(snapshot, "READY");
            addWorkspaceReference(transaction, workspaceId, uid, stored);
            transaction.update(fileRef, "status", "READY", "readyAt", Timestamp.now());
            return stored;
        });
    }

    public boolean cancelReservation(String uid, String fileId) {
        DocumentReference ref = firestore.collection(PDF_FILES).document(fileId);
        return transact(transaction -> {
            DocumentSnapshot snapshot = await(transaction.get(ref));
            if (snapshot.exists() && uid.equals(snapshot.getString("ownerUid"))
                    && "UPLOADING".equals(snapshot.getString("status"))) {
                transaction.delete(ref);
                return true;
            }
            return false;
        });
    }

    public StoredPdf requireReadable(String uid, String workspaceId, String fileId) {
        requireMembership(workspaceId, uid, false);
        Query referenceQuery = firestore.collection(WORKSPACE_ARTICLES)
                .whereEqualTo("workspaceId", workspaceId)
                .whereEqualTo("privatePdfRef", fileId)
                .limit(1);
        QuerySnapshot refs = await(referenceQuery.get());
        if (refs.isEmpty()) {
            throw new PdfApiException(HttpStatus.NOT_FOUND, "PDF was not found in this workspace.");
        }
        DocumentSnapshot file = await(firestore.collection(PDF_FILES).document(fileId).get());
        if (!file.exists() || !"READY".equals(file.getString("status"))) {
            throw new PdfApiException(HttpStatus.NOT_FOUND, "PDF file was not found.");
        }
        return toStoredPdf(file);
    }

    public PdfRemoval removeWorkspaceReference(String uid, String workspaceId, String fileId) {
        return transact(transaction -> {
            String role = requireMembership(transaction, workspaceId, uid);
            DocumentReference fileRef = firestore.collection(PDF_FILES).document(fileId);
            DocumentSnapshot file = await(transaction.get(fileRef));
            if (!file.exists() || !"READY".equals(file.getString("status"))) {
                throw new PdfApiException(HttpStatus.NOT_FOUND, "PDF was not found.");
            }

            String ownerUid = file.getString("ownerUid");
            String refId = workspaceReferenceId(workspaceId, fileId);
            DocumentReference workspaceRef = firestore.collection(WORKSPACE_ARTICLES).document(refId);
            DocumentSnapshot reference = await(transaction.get(workspaceRef));
            if (!reference.exists()) {
                throw new PdfApiException(HttpStatus.NOT_FOUND, "PDF was not found in this workspace.");
            }
            Long citationCount = reference.getLong("citationCount");
            if (citationCount != null && citationCount > 0) {
                throw new PdfApiException(HttpStatus.CONFLICT, "Remove linked citations before removing this PDF source.");
            }
            String addedBy = reference.getString("addedBy");
            if (!uid.equals(ownerUid) && !uid.equals(addedBy) && !isManager(role)) {
                throw new PdfApiException(HttpStatus.FORBIDDEN, "Only the uploader or a workspace manager can remove this PDF.");
            }
            Query remainingReferences = firestore.collection(WORKSPACE_ARTICLES)
                    .whereEqualTo("privatePdfRef", fileId);
            List<QueryDocumentSnapshot> allReferences = await(transaction.get(remainingReferences)).getDocuments();
            boolean hasMoreReferences = allReferences.stream()
                    .anyMatch(row -> !row.getId().equals(refId));
            transaction.delete(workspaceRef);
            if (!hasMoreReferences) {
                transaction.delete(fileRef);
            }
            return new PdfRemoval(ownerUid, file.getString("sha256"), !hasMoreReferences);
        });
    }

    private void addWorkspaceReference(Transaction transaction, String workspaceId, String uid, StoredPdf pdf)
            throws ExecutionException, InterruptedException {
        DocumentReference reference = firestore.collection(WORKSPACE_ARTICLES)
                .document(workspaceReferenceId(workspaceId, pdf.fileId()));
        DocumentSnapshot existing = await(transaction.get(reference));
        if (existing.exists()) return;

        Query currentSources = firestore.collection(WORKSPACE_ARTICLES)
                .whereEqualTo("workspaceId", workspaceId);
        QuerySnapshot rows = await(transaction.get(currentSources));
        long nextValue = rows.getDocuments().stream()
                .map(row -> row.getLong("sourceNo"))
                .filter(value -> value != null)
                .mapToLong(Long::longValue)
                .max().orElse(0) + 1;
        if (nextValue > Integer.MAX_VALUE) {
            throw new PdfApiException(HttpStatus.CONFLICT, "Workspace source number limit was reached.");
        }
        int nextSourceNo = (int) nextValue;
        Map<String, Object> values = new HashMap<>();
        values.put("workspaceId", workspaceId);
        values.put("privatePdfRef", pdf.fileId());
        values.put("addedBy", uid);
        values.put("sourceNo", nextSourceNo);
        values.put("addedAt", Timestamp.now());
        transaction.set(reference, values);
    }

    private void requireCanWrite(Transaction transaction, String workspaceId, String uid)
            throws ExecutionException, InterruptedException {
        String role = requireMembership(transaction, workspaceId, uid);
        if ("viewer".equals(role)) {
            throw new PdfApiException(HttpStatus.FORBIDDEN, "Viewer role cannot add or remove PDFs.");
        }
    }

    private String requireMembership(Transaction transaction, String workspaceId, String uid)
            throws ExecutionException, InterruptedException {
        Query memberQuery = firestore.collection(MEMBERS)
                .whereEqualTo("workspaceId", workspaceId)
                .whereEqualTo("uid", uid)
                .limit(1);
        QuerySnapshot members = await(transaction.get(memberQuery));
        if (members.isEmpty()) {
            throw new PdfApiException(HttpStatus.FORBIDDEN, "Workspace membership is required.");
        }
        QueryDocumentSnapshot member = members.getDocuments().getFirst();
        String role = stringValue(member.get("role"), "viewer").toLowerCase();
        if (!List.of("owner", "admin", "member", "viewer").contains(role)) {
            throw new PdfApiException(HttpStatus.FORBIDDEN, "Workspace role is invalid.");
        }
        return role;
    }

    private void requireMembership(String workspaceId, String uid, boolean write) {
        Query query = firestore.collection(MEMBERS)
                .whereEqualTo("workspaceId", workspaceId)
                .whereEqualTo("uid", uid)
                .limit(1);
        QuerySnapshot members = await(query.get());
        if (members.isEmpty()) {
            throw new PdfApiException(HttpStatus.FORBIDDEN, "Workspace membership is required.");
        }
        String role = stringValue(members.getDocuments().getFirst().get("role"), "viewer").toLowerCase();
        if (write && "viewer".equals(role)) {
            throw new PdfApiException(HttpStatus.FORBIDDEN, "Viewer role cannot change PDFs.");
        }
    }

    private static boolean isManager(String role) {
        return "owner".equals(role) || "admin".equals(role);
    }

    private static String fileId(String uid, String sha256) {
        return uid + "_" + sha256;
    }

    private static String workspaceReferenceId(String workspaceId, String fileId) {
        return sha256(workspaceId + ":" + fileId);
    }

    private static String sha256(String value) {
        try {
            byte[] digest = java.security.MessageDigest.getInstance("SHA-256")
                    .digest(value.getBytes(java.nio.charset.StandardCharsets.UTF_8));
            return java.util.HexFormat.of().formatHex(digest);
        } catch (java.security.NoSuchAlgorithmException exception) {
            throw new IllegalStateException(exception);
        }
    }

    private static StoredPdf toStoredPdf(DocumentSnapshot snapshot) {
        return toStoredPdf(snapshot, snapshot.getString("status"));
    }

    private static StoredPdf toStoredPdf(DocumentSnapshot snapshot, String status) {
        return new StoredPdf(
                snapshot.getId(),
                stringValue(snapshot.get("ownerUid"), ""),
                stringValue(snapshot.get("sha256"), ""),
                numberValue(snapshot.get("sizeBytes")),
                (int) numberValue(snapshot.get("pageCount")),
                stringValue(snapshot.get("displayName"), "document.pdf"),
                status);
    }

    private static long numberValue(Object value) {
        return value instanceof Number number ? number.longValue() : 0;
    }

    private static String stringValue(Object value, String fallback) {
        return value instanceof String string && !string.isBlank() ? string : fallback;
    }

    private static <T> T await(ApiFuture<T> future) {
        try {
            return future.get();
        } catch (InterruptedException exception) {
            Thread.currentThread().interrupt();
            throw new PdfApiException(HttpStatus.SERVICE_UNAVAILABLE, "Firestore request was interrupted.");
        } catch (ExecutionException exception) {
            Throwable cause = exception.getCause();
            if (cause instanceof PdfApiException apiException) throw apiException;
            throw new PdfApiException(HttpStatus.SERVICE_UNAVAILABLE, "Firestore is temporarily unavailable.");
        }
    }

    private <T> T transact(Transaction.Function<T> function) {
        try {
            return firestore.runTransaction(function).get();
        } catch (InterruptedException exception) {
            Thread.currentThread().interrupt();
            throw new PdfApiException(HttpStatus.SERVICE_UNAVAILABLE, "Firestore request was interrupted.");
        } catch (ExecutionException exception) {
            Throwable cause = exception.getCause();
            if (cause instanceof PdfApiException apiException) throw apiException;
            throw new PdfApiException(HttpStatus.SERVICE_UNAVAILABLE, "Firestore transaction failed.");
        }
    }
}
