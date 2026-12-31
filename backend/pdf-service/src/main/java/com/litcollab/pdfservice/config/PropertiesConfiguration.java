package com.litcollab.pdfservice.config;

import com.litcollab.pdfservice.storage.PdfStorageProperties;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.context.annotation.Configuration;

@Configuration
@EnableConfigurationProperties(PdfStorageProperties.class)
public class PropertiesConfiguration {
}
