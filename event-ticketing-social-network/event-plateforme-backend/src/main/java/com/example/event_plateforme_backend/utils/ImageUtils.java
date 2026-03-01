package com.example.event_plateforme_backend.utils;

import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.mock.web.MockMultipartFile;
import org.springframework.stereotype.Component;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.net.URLConnection;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Component
public class ImageUtils {

    public static MockMultipartFile downloadImageAsMockMultipart(String imageUrl) throws IOException, IOException {
        URL url = new URL(imageUrl);
        URLConnection connection = url.openConnection();
        String fileName = Paths.get(url.getPath()).getFileName().toString();
        String contentType = connection.getContentType();

        try (InputStream is = connection.getInputStream()) {
            return new MockMultipartFile("file", fileName, contentType, is);
        }
    }
    // Rename image file with timestamps + UUID
    public static String renameImageFile(String originalFileName) {
        String timestamp = String.valueOf(System.currentTimeMillis());
        String uuid = java.util.UUID.randomUUID().toString();
        String extension = originalFileName.contains(".") ? originalFileName.substring(originalFileName.lastIndexOf(".")) : ".jpg";
        return "IJA_IMG_" + timestamp + "_" + uuid.substring(0, uuid.indexOf("-")).toUpperCase() + extension;
    }

    public static List<String> constructImageUrls(List<String> imagePaths, String endpoint) {
        List<String> imageUrls = new ArrayList<>();

        String baseUrl = ServletUriComponentsBuilder.fromCurrentContextPath().toUriString();

        for (String imagePath : imagePaths) {
            String imageUrl = (imagePath != null) ? baseUrl +"/"+ endpoint +"/images/" + imagePath : null;
            imageUrls.add(imageUrl);
        }
        return imageUrls;
    }

    public static Map<String, Object> getImage(@PathVariable String imageName, String path) throws IOException {
        Path imagePath = Paths.get("uploads/" + path).resolve(imageName).normalize();
        Resource resource = new UrlResource(imagePath.toUri());

        if (!resource.exists() || !resource.isReadable()) {
            return Map.of();
        }


        // Auto-detect file type
        String contentType = Files.probeContentType(imagePath);
        if (contentType == null) {
            contentType = "application/octet-stream"; // Fallback type
        }

        return Map.of(
                "name", resource,
                "size", resource.contentLength(),
                "contentType", contentType
        );
    }

    public static void deleteImage(String imageName, String s) {
        Path imagePath = Paths.get("uploads/" + s).resolve(imageName).normalize();
        try {
            Files.deleteIfExists(imagePath);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
