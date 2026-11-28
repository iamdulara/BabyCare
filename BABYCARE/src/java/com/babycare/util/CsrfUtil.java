
package com.babycare.util;

import java.security.MessageDigest;
import java.security.SecureRandom;
import javax.servlet.http.HttpSession;

public final class CsrfUtil {

    private static final String SESSION_KEY = "CSRF_TOKEN";
    private static final SecureRandom RANDOM = new SecureRandom();

    private CsrfUtil() {
    }

    public static String getToken(HttpSession session) {

        synchronized (session) {

            String token = (String) session.getAttribute(SESSION_KEY);

            if (token == null) {

                byte[] bytes = new byte[32];
                RANDOM.nextBytes(bytes);

                StringBuilder sb = new StringBuilder();

                for (byte b : bytes) {
                    sb.append(String.format("%02x", b & 0xff));
                }

                token = sb.toString();

                session.setAttribute(SESSION_KEY, token);
            }

            return token;
        }
    }

    public static boolean isValid(HttpSession session, String submittedToken) {

        if (session == null || submittedToken == null) {
            return false;
        }

        Object stored = session.getAttribute(SESSION_KEY);

        if (!(stored instanceof String)) {
            return false;
        }

        byte[] expected = ((String) stored).getBytes(
                java.nio.charset.StandardCharsets.UTF_8);

        byte[] actual = submittedToken.getBytes(
                java.nio.charset.StandardCharsets.UTF_8);

        return MessageDigest.isEqual(expected, actual);
    }
}
