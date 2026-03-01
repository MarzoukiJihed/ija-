package com.example.event_plateforme_backend.utils;

public class TextUtils {
    public static String normalize(String input) {
        if (input == null) return null;
        return java.text.Normalizer
                .normalize(input, java.text.Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "");
    }
}

