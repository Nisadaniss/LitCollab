package com.litcollab.pdfservice.pdf;

import com.litcollab.pdfservice.firestore.FirestorePdfRepository;
import com.litcollab.pdfservice.firestore.PdfRemoval;
import com.litcollab.pdfservice.firestore.StoredPdf;
import com.litcollab.pdfservice.firestore.UploadReservation;
import com.litcollab.pdfservice.storage.PdfDiskStorage;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.nio.file.Files;
import java.nio.file.Path;

@Service
public class PdfService {
    private final FirestorePdfRepository repository;
    private final PdfUploadValidator validator;
    private final PdfDiskStorage storage;

    public PdfService(FirestorePdfRepository repository, PdfUploadValidator validator, PdfDiskStorage storage) {
        this.repository = repository;
        this.validator = validator;
        this.storage = storage;
    }

    public PdfUploadResponse upload(String uid, String workspaceId, MultipartFile multipartFile) {
        ValidatedPdf validated = validator.validateAndCopy(multipartFile, storage.temporaryRoot());
        UploadReservation reservation = null;
        try {
            reservation = repository.reserve(uid, workspaceId, validated);
            if (reservation.alreadyReady()) {
                deleteTemporaryQuietly(validated.temporaryPath());
                return response(reservation.storedPdf(), true);
            }

            storage.moveIntoStorage(validated, uid, validated.sha256());
            StoredPdf saved = repository.completeUpload(uid, workspaceId, reservation.fileId());
            return response(saved, false);
        } catch (RuntimeException exception) {
            if (reservation != null && !reservation.alreadyReady()) {
                boolean canDeleteStoredFile = repository.cancelReservation(uid, reservation.fileId());
                if (canDeleteStoredFile) {
                    try {
                        storage.delete(uid, validated.sha256());
                    } catch (RuntimeException ignored) {
                        // The failed reservation is not READY and cannot be served.
                    }
                }
            }
            throw exception;
        } finally {
            deleteTemporaryQuietly(validated.temporaryPath());
        }
    }

    public StoredPdf readable(String uid, String workspaceId, String fileId) {
        return repository.requireReadable(uid, workspaceId, fileId);
    }

    public Path pathFor(StoredPdf pdf) {
        return storage.existingPath(pdf.ownerUid(), pdf.sha256());
    }

    public PdfTextResponse extractText(String uid, String workspaceId, String fileId) {
        StoredPdf pdf = readable(uid, workspaceId, fileId);
        String text = validator.extractText(pathFor(pdf));
        return new PdfTextResponse(pdf.fileId(), pdf.displayName(), pdf.pageCount(), text);
    }

    public void remove(String uid, String workspaceId, String fileId) {
        PdfRemoval removal = repository.removeWorkspaceReference(uid, workspaceId, fileId);
        if (removal.storageCanBeDeleted()) {
            storage.delete(removal.ownerUid(), removal.sha256());
        }
    }

    private static PdfUploadResponse response(StoredPdf storedPdf, boolean alreadyUploaded) {
        return new PdfUploadResponse(storedPdf.fileId(), storedPdf.displayName(), storedPdf.sizeBytes(),
                storedPdf.pageCount(), storedPdf.sha256(), alreadyUploaded);
    }

    private static void deleteTemporaryQuietly(Path path) {
        try {
            Files.deleteIfExists(path);
        } catch (java.io.IOException ignored) {
            // Best-effort cleanup of an untrusted temporary upload.
        }
    }
}
