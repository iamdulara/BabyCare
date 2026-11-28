package com.babycare.util;

import java.security.SecureRandom;

/**
 * Generates VARCHAR(20) primary keys: prefix + epochMillis + 3 random digits.
 * Example: CH1763100000000123  (18 chars, fits VARCHAR(20))
 */
public final class IdGenerator {

    private static final SecureRandom R = new SecureRandom();

    private IdGenerator() { }

    public static String next(String prefix) {
        return prefix + System.currentTimeMillis()
                      + String.format("%03d", R.nextInt(1000));
    }

    /** 6-digit OTP for Forgot Password module. */
    public static String otp() {
        return String.valueOf(100000 + R.nextInt(900000));
    }
}