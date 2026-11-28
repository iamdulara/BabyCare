package com.babycare.util;

import java.time.LocalDate;
import java.util.regex.Pattern;

/**
 * Server-side input validation.
 * (Synopsis 12 - "Input validation techniques are applied")
 */
public final class Validator {

    private static final Pattern EMAIL =
        Pattern.compile("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");

    private static final Pattern MOBILE =
        Pattern.compile("^[6-9][0-9]{9}$");

    private Validator() { }

    public static boolean blank(String s) {
        return s == null || s.trim().isEmpty();
    }

    public static boolean email(String s) {
        return s != null && EMAIL.matcher(s.trim()).matches();
    }

    public static boolean mobile(String s) {
        return s != null && MOBILE.matcher(s.trim()).matches();
    }

    public static boolean len(String s, int max) {
        return s != null && s.trim().length() <= max;
    }

    /** Min 8 chars, 1 uppercase, 1 lowercase, 1 digit. */
    public static boolean password(String s) {
        return s != null && s.length() >= 8
                && s.matches(".*[A-Z].*")
                && s.matches(".*[a-z].*")
                && s.matches(".*[0-9].*");
    }

    /** Past or today only (DOB, illness date). Returns null if invalid/future. */
    public static LocalDate pastDate(String s) {
        try {
            LocalDate d = LocalDate.parse(s.trim());
            return d.isAfter(LocalDate.now()) ? null : d;
        } catch (Exception e) {
            return null;
        }
    }

    /** Any valid date (treatment date can be future). Returns null if invalid. */
    public static LocalDate anyDate(String s) {
        try {
            return LocalDate.parse(s.trim());
        } catch (Exception e) {
            return null;
        }
    }

    /** Whole number >= 0 (guests, quantity). Returns null if invalid. */
    public static Integer nonNegativeInt(String s) {
        try {
            int v = Integer.parseInt(s.trim());
            return v < 0 ? null : v;
        } catch (Exception e) {
            return null;
        }
    }

    public static String trim(String s) {
        return s == null ? null : s.trim();
    }

    public static String nz(String s) {
        return s == null ? "" : s;
    }
}