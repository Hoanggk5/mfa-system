package com.mfasystem.config;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordEncoder {

    // hash password
    public static String encode(String rawPassword) {
        return BCrypt.hashpw(rawPassword, BCrypt.gensalt(10));
    }

    // check password
    public static boolean matches(String rawPassword, String hashedPassword) {
        return BCrypt.checkpw(rawPassword, hashedPassword);
    }
}