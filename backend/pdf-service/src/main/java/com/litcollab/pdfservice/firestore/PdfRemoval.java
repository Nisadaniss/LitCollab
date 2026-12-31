package com.litcollab.pdfservice.firestore;

public record PdfRemoval(String ownerUid, String sha256, boolean storageCanBeDeleted) {
}
