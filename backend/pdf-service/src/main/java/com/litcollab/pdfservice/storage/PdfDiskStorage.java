package com.litcollab.pdfservice.storage;

import com.litcollab.pdfservice.api.PdfApiException;
import com.litcollab.pdfservice.pdf.ValidatedPdf;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

@Component
public class PdfDiskStorage {
    private final Path storageRoot;
    private final Path temporaryRoot;

    public PdfDiskStorage(PdfStorageProperties properties) {
        this.storageRoot = Path.of(properties.getStorageRoot()).toAbsolutePath().normalize();
        this.temporaryRoot = Path.of(properties.getTemporaryRoot()).toAbsolutePath().normalize();
    }

    public Path temporaryRoot() {
        return temporaryRoot;
    }

    public Path destination(String uid, String sha256) {
        if (uid == null || !uid.matches("[A-Za-z0-9_-]{1,128}")
                || sha256 == null || !sha256.matches("[a-f0-9]{64}")) {
            throw new PdfApiException(HttpStatus.BAD_REQUEST, "Invalid PDF storage key.");
        }
        Path destination = storageRoot.resolve(uid).resolve(sha256 + ".pdf").normalize();
        if (!destination.startsWith(storageRoot)) {
            throw new PdfApiException(HttpStatus.BAD_REQUEST, "Invalid PDF storage key.");
        }
        return destination;
    }

    public Path moveIntoStorage(ValidatedPdf upload, String uid, String sha256) {
        Path destination = destination(uid, sha256);
        try {
            Files.createDirectories(destination.getParent());
            if (Files.exists(destination)) {
                Files.deleteIfExists(upload.temporaryPath());
                return destination;
            }
            try {
                Files.move(upload.temporaryPath(), destination, StandardCopyOption.ATOMIC_MOVE);
            } catch (IOException atomicMoveUnsupported) {
                Files.move(upload.temporaryPath(), destination, StandardCopyOption.REPLACE_EXISTING);
            }
            return destination;
        } catch (IOException exception) {
            throw new PdfApiException(HttpStatus.INTERNAL_SERVER_ERROR, "PDF could not be saved to private storage.");
        }
    }

    public InputStream open(String uid, String sha256) {
        Path path = destination(uid, sha256);
        try {
            if (!Files.isRegularFile(path)) {
                throw new PdfApiException(HttpStatus.NOT_FOUND, "PDF file was not found.");
            }
            return Files.newInputStream(path);
        } catch (IOException exception) {
            throw new PdfApiException(HttpStatus.NOT_FOUND, "PDF file was not found.");
        }
    }

    public Path existingPath(String uid, String sha256) {
        Path path = destination(uid, sha256);
        if (!Files.isRegularFile(path)) {
            throw new PdfApiException(HttpStatus.NOT_FOUND, "PDF file was not found.");
        }
        return path;
    }

    public void delete(String uid, String sha256) {
        try {
            Files.deleteIfExists(destination(uid, sha256));
        } catch (IOException exception) {
            throw new PdfApiException(HttpStatus.INTERNAL_SERVER_ERROR, "PDF file could not be deleted.");
        }
    }
}
