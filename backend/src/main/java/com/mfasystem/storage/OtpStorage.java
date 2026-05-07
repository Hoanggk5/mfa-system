package com.mfasystem.storage;

import java.util.Optional;

public interface OtpStorage {

    void saveOtp(Long userId, String otp, int ttlSeconds);

    Optional<String> getOtp(Long userId);

    void deleteOtp(Long userId);
}
