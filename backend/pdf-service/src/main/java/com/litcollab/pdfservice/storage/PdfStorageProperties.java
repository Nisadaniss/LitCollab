package com.litcollab.pdfservice.storage;

import org.springframework.boot.context.properties.ConfigurationProperties;

@ConfigurationProperties(prefix = "litcollab.pdf")
public class PdfStorageProperties {
    private String storageRoot = "./pdf-private-storage";
    private String temporaryRoot = "./pdf-private-storage/tmp";

    public String getStorageRoot() {
        return storageRoot;
    }

    public void setStorageRoot(String storageRoot) {
        this.storageRoot = storageRoot;
    }

    public String getTemporaryRoot() {
        return temporaryRoot;
    }

    public void setTemporaryRoot(String temporaryRoot) {
        this.temporaryRoot = temporaryRoot;
    }
}
