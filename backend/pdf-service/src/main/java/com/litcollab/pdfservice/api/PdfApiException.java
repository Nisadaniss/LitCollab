package com.litcollab.pdfservice.api;

import org.springframework.http.HttpStatus;

public class PdfApiException extends RuntimeException {
    private final HttpStatus status;

    public PdfApiException(HttpStatus status, String message) {
        super(message);
        this.status = status;
    }

    public HttpStatus status() {
        return status;
    }
}
