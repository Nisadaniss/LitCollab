package com.litcollab.pdfservice.firestore;

public record StoredPdf(
        String fileId,
        String ownerUid,
        String sha256,
        long sizeBytes,
        int pageCount,
        String displayName,
        String status) {
}
