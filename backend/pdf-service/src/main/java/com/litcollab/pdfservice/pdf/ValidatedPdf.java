package com.litcollab.pdfservice.pdf;

import java.nio.file.Path;

public record ValidatedPdf(Path temporaryPath, String sha256, long sizeBytes, int pageCount, String displayName) {
}
