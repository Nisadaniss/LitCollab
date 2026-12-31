package com.litcollab.pdfservice.firestore;

public record UploadReservation(String fileId, boolean alreadyReady, StoredPdf storedPdf) {
}
