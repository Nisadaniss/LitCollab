package com.litcollab.pdfservice.pdf;

import com.litcollab.pdfservice.api.PdfApiException;
import org.apache.pdfbox.Loader;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;

@Component
public class PdfUploadValidator {
    public static final long MAX_BYTES = 10L * 1024 * 1024;
    public static final int MAX_PAGES = 15;

    public ValidatedPdf validateAndCopy(MultipartFile upload, Path temporaryDirectory) {
        if (upload == null || upload.isEmpty()) {
            throw new PdfApiException(HttpStatus.BAD_REQUEST, "Choose a non-empty PDF file.");
        }
        if (upload.getSize() > MAX_BYTES) {
            throw new PdfApiException(HttpStatus.PAYLOAD_TOO_LARGE, "PDF size must not exceed 10 MB.");
        }

        Path temporaryFile = null;
        try {
            Files.createDirectories(temporaryDirectory);
            temporaryFile = Files.createTempFile(temporaryDirectory, "litcollab-upload-", ".tmp");
            try (var input = upload.getInputStream()) {
                Files.copy(input, temporaryFile, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
            }
            long actualSize = Files.size(temporaryFile);
            if (actualSize == 0 || actualSize > MAX_BYTES) {
                throw new PdfApiException(HttpStatus.PAYLOAD_TOO_LARGE, "PDF size must be between 1 byte and 10 MB.");
            }

            String sha256 = sha256(temporaryFile);
            try (PDDocument document = Loader.loadPDF(temporaryFile.toFile())) {
                int pages = document.getNumberOfPages();
                if (pages < 1 || pages > MAX_PAGES) {
                    throw new PdfApiException(HttpStatus.BAD_REQUEST, "PDF must contain between 1 and 15 pages.");
                }
                return new ValidatedPdf(temporaryFile, sha256, actualSize, pages,
                        safeDisplayName(upload.getOriginalFilename()));
            }
        } catch (PdfApiException exception) {
            deleteQuietly(temporaryFile);
            throw exception;
        } catch (IOException exception) {
            deleteQuietly(temporaryFile);
            throw new PdfApiException(HttpStatus.BAD_REQUEST, "The selected file is not a readable PDF.");
        }
    }

    public String extractText(Path path) {
        try (PDDocument document = Loader.loadPDF(path.toFile())) {
            return new PDFTextStripper().getText(document);
        } catch (IOException exception) {
            throw new PdfApiException(HttpStatus.INTERNAL_SERVER_ERROR, "PDF text could not be extracted.");
        }
    }

    private static String sha256(Path path) throws IOException {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            try (var input = Files.newInputStream(path)) {
                byte[] buffer = new byte[8192];
                int read;
                while ((read = input.read(buffer)) != -1) {
                    digest.update(buffer, 0, read);
                }
            }
            return HexFormat.of().formatHex(digest.digest());
        } catch (NoSuchAlgorithmException exception) {
            throw new IllegalStateException("SHA-256 is not available", exception);
        }
    }

    private static String safeDisplayName(String originalName) {
        if (originalName == null || originalName.isBlank()) {
            return "document.pdf";
        }
        String name = Path.of(originalName.replace('\\', '/')).getFileName().toString()
                .replaceAll("[\\p{Cntrl}]", "")
                .replaceAll("[^\\p{L}\\p{N}._ -]", "_");
        if (!name.toLowerCase().endsWith(".pdf")) {
            name += ".pdf";
        }
        return name.length() > 120 ? name.substring(name.length() - 120) : name;
    }

    private static void deleteQuietly(Path path) {
        if (path == null) return;
        try {
            Files.deleteIfExists(path);
        } catch (IOException ignored) {
            // The temporary directory is private and stale uploads are safe to remove manually.
        }
    }
}
