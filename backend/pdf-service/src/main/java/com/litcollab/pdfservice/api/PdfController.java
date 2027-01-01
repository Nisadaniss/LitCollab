package com.litcollab.pdfservice.api;

import com.litcollab.pdfservice.firestore.StoredPdf;
import com.litcollab.pdfservice.pdf.PdfService;
import com.litcollab.pdfservice.pdf.PdfTextResponse;
import com.litcollab.pdfservice.pdf.PdfUploadResponse;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestPart;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;

import java.nio.charset.StandardCharsets;

@RestController
@RequestMapping("/api")
public class PdfController {
    private final PdfService pdfService;

    public PdfController(PdfService pdfService) {
        this.pdfService = pdfService;
    }

    @GetMapping("/health")
    public HealthResponse health() {
        return new HealthResponse("ok", "pdf-service");
    }

    @PostMapping(value = "/workspaces/{workspaceId}/pdfs", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public PdfUploadResponse upload(
            @AuthenticationPrincipal String uid,
            @PathVariable String workspaceId,
            @RequestPart("file") MultipartFile file) {
        return pdfService.upload(uid, workspaceId, file);
    }

    @GetMapping("/workspaces/{workspaceId}/pdfs/{fileId}")
    public ResponseEntity<Resource> download(
            @AuthenticationPrincipal String uid,
            @PathVariable String workspaceId,
            @PathVariable String fileId) {
        StoredPdf pdf = pdfService.readable(uid, workspaceId, fileId);
        Resource body = new FileSystemResource(pdfService.pathFor(pdf));
        return ResponseEntity.ok()
                .contentType(MediaType.APPLICATION_PDF)
                .contentLength(pdf.sizeBytes())
                .header(HttpHeaders.CONTENT_DISPOSITION,
                        ContentDisposition.attachment().filename(pdf.displayName(), StandardCharsets.UTF_8).build().toString())
                .body(body);
    }

    @GetMapping("/workspaces/{workspaceId}/pdfs/{fileId}/metadata")
    public PdfUploadResponse metadata(
            @AuthenticationPrincipal String uid,
            @PathVariable String workspaceId,
            @PathVariable String fileId) {
        StoredPdf pdf = pdfService.readable(uid, workspaceId, fileId);
        return new PdfUploadResponse(pdf.fileId(), pdf.displayName(), pdf.sizeBytes(),
                pdf.pageCount(), pdf.sha256(), true);
    }

    @GetMapping("/workspaces/{workspaceId}/pdfs/{fileId}/text")
    public PdfTextResponse extractText(
            @AuthenticationPrincipal String uid,
            @PathVariable String workspaceId,
            @PathVariable String fileId) {
        return pdfService.extractText(uid, workspaceId, fileId);
    }

    @DeleteMapping("/workspaces/{workspaceId}/pdfs/{fileId}")
    public ResponseEntity<Void> remove(
            @AuthenticationPrincipal String uid,
            @PathVariable String workspaceId,
            @PathVariable String fileId) {
        pdfService.remove(uid, workspaceId, fileId);
        return ResponseEntity.noContent().build();
    }

    public record HealthResponse(String status, String service) {
    }
}
