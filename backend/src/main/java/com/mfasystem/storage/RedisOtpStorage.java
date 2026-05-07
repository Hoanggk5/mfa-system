package com.mfasystem.storage;

import org.springframework.context.annotation.Primary;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import lombok.RequiredArgsConstructor;

import java.util.Optional;
import java.util.concurrent.TimeUnit;

@Service
@Primary // 🔥 Thẻ này cực kỳ quan trọng!
@RequiredArgsConstructor
public class RedisOtpStorage implements OtpStorage {

    private final RedisTemplate<String, String> redisTemplate;

    private static final String KEY_PREFIX = "otp:user:";
    private static final String ATTEMPT_PREFIX = "otp_attempt:user:";
    private static final String REQUEST_PREFIX = "otp_request:user:";

    // ===============================
    // LƯU OTP
    // ===============================
    @Override
    public void saveOtp(Long userId, String otp, int ttlSeconds) {
        String key = KEY_PREFIX + userId;
        String attemptKey = ATTEMPT_PREFIX + userId;

        System.out.println("💾 REDIS SAVE OTP: key=" + key + ", otp=" + otp + ", ttl=" + ttlSeconds);
        redisTemplate.opsForValue().set(key, otp, ttlSeconds, TimeUnit.SECONDS);

        // reset số lần nhập sai
        redisTemplate.delete(attemptKey);
        System.out.println("✅ OTP SAVED TO REDIS: " + key);
    }

    @Override
    public Optional<String> getOtp(Long userId) {
        String key = KEY_PREFIX + userId;
        String otp = redisTemplate.opsForValue().get(key);
        System.out.println("🔍 REDIS GET OTP: key=" + key + ", otp=" + otp);
        return Optional.ofNullable(otp);
    }

    @Override
    public void deleteOtp(Long userId) {
        String key = KEY_PREFIX + userId;
        System.out.println("🗑️ DELETE OTP: key=" + key);
        redisTemplate.delete(key);
        redisTemplate.delete(ATTEMPT_PREFIX + userId);
    }

    // ===============================
    // ĐẾM SAI OTP
    // ===============================
    public Long incrementFailAttempt(Long userId) {
        String key = ATTEMPT_PREFIX + userId;

        Long attempts = redisTemplate.opsForValue().increment(key);

        // set TTL cho attempt (tránh rác)
        redisTemplate.expire(key, 300, TimeUnit.SECONDS);

        return attempts;
    }

    // ===============================
    // RATE LIMIT REQUEST OTP (60s)
    // ===============================
    public boolean canRequestOtp(Long userId) {
        String key = REQUEST_PREFIX + userId;

        Boolean exists = redisTemplate.hasKey(key);

        if (Boolean.TRUE.equals(exists)) {
            return false; // đang cooldown
        }

        // set key 60s
        redisTemplate.opsForValue().set(key, "1", 60, TimeUnit.SECONDS);
        return true;
    }

    public long getRemainingCooldown(Long userId) {
        String key = REQUEST_PREFIX + userId;
        Long ttl = redisTemplate.getExpire(key, TimeUnit.SECONDS);
        return ttl != null ? ttl : 0;
    }

}