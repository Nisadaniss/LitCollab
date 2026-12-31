package com.litcollab.pdfservice.pdf;

public record PdfTextResponse(String fileId, String displayName, int pageCount, String text) {
}
