package com.litcollab.pdfservice.api;

import org.springframework.http.ResponseEntity;
import org.springframework.web.multipart.support.MissingServletRequestPartException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.multipart.MaxUploadSizeExceededException;

@RestControllerAdvice
public class ApiExceptionHandler {
    @ExceptionHandler(PdfApiException.class)
    ResponseEntity<ApiError> handlePdfApiException(PdfApiException exception) {
        return ResponseEntity.status(exception.status())
                .body(ApiError.of(exception.status().name(), exception.getMessage()));
    }

    @ExceptionHandler(MaxUploadSizeExceededException.class)
    ResponseEntity<ApiError> handleMaxUploadSizeExceeded() {
        return ResponseEntity.badRequest()
                .body(ApiError.of("PDF_TOO_LARGE", "PDF size must not exceed 10 MB."));
    }

    @ExceptionHandler(MissingServletRequestPartException.class)
    ResponseEntity<ApiError> handleMissingFile() {
        return ResponseEntity.badRequest()
                .body(ApiError.of("FILE_REQUIRED", "Multipart field 'file' is required."));
    }

    @ExceptionHandler(Exception.class)
    ResponseEntity<ApiError> handleUnexpected(Exception exception) {
        return ResponseEntity.internalServerError()
                .body(ApiError.of("INTERNAL_ERROR", "The PDF request could not be completed."));
    }
}
