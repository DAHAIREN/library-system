package com.example.library.util;

public class XSSUtil {
    private static final String[] ESCAPE_CHARS = {"&", "<", ">", "\"", "'", "/"};
    private static final String[] ESCAPE_REPLACEMENTS = {"&amp;", "&lt;", "&gt;", "&quot;", "&#x27;", "&#x2F;"};

    public static String escape(String input) {
        if (input == null) {
            return null;
        }
        String result = input;
        for (int i = 0; i < ESCAPE_CHARS.length; i++) {
            result = result.replace(ESCAPE_CHARS[i], ESCAPE_REPLACEMENTS[i]);
        }
        return result;
    }

    public static String unescape(String input) {
        if (input == null) {
            return null;
        }
        String result = input;
        for (int i = ESCAPE_REPLACEMENTS.length - 1; i >= 0; i--) {
            result = result.replace(ESCAPE_REPLACEMENTS[i], ESCAPE_CHARS[i]);
        }
        return result;
    }

    public static String stripTags(String input) {
        if (input == null) {
            return null;
        }
        return input.replaceAll("<[^>]*>", "");
    }

    public static boolean containsXSS(String input) {
        if (input == null) {
            return false;
        }
        String lower = input.toLowerCase();
        return lower.contains("<script") || lower.contains("javascript:") || 
               lower.contains("eval(") || lower.contains("onerror") ||
               lower.contains("onload") || lower.contains("<iframe") ||
               lower.contains("<svg") || lower.contains("data:");
    }
}