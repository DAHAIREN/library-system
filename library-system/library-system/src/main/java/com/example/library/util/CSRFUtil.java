package com.example.library.util;

import javax.servlet.http.HttpSession;
import java.util.UUID;

public class CSRFUtil {
    private static final String CSRF_TOKEN_KEY = "csrf_token";

    public static String generateToken(HttpSession session) {
        String token = UUID.randomUUID().toString();
        session.setAttribute(CSRF_TOKEN_KEY, token);
        return token;
    }

    public static String getToken(HttpSession session) {
        return (String) session.getAttribute(CSRF_TOKEN_KEY);
    }

    public static boolean validateToken(HttpSession session, String token) {
        String storedToken = getToken(session);
        return storedToken != null && storedToken.equals(token);
    }

    public static void invalidateToken(HttpSession session) {
        session.removeAttribute(CSRF_TOKEN_KEY);
    }
}