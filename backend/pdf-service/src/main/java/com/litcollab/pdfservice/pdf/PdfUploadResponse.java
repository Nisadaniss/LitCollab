package com.litcollab.pdfservice.pdf;

public record PdfUploadResponse(
        String fileId,
        String displayName,
        long sizeBytes,
        int pageCount,
        String sha256,
        boolean alreadyUploaded) {
}
