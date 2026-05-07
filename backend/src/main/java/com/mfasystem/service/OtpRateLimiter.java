// package com.mfasystem.service;

// import com.mfasystem.exception.RateLimitExceededException;
// import lombok.RequiredArgsConstructor;
// import org.springframework.data.redis.core.StringRedisTemplate;
// import org.springframework.stereotype.Service;

// import java.util.concurrent.TimeUnit;

// @Service
// @RequiredArgsConstructor
// public class OtpRateLimiter {

// private final StringRedisTemplate redisTemplate;
// // Prefix tạo key khóa mõm: "otp_cooldown:user:5"
// private static final String COOLDOWN_PREFIX = "otp_cooldown:user:";

// /**
// * Kiểm tra xem user có đang bị khóa 60s không.
// * Nếu không, cho phép qua và bắt đầu đếm lùi 60s.
// */
// public void checkAndApplyCooldown(Long userId) {
// String key = COOLDOWN_PREFIX + userId;

// // 1. Kiểm tra xem key này có tồn tại không
// Boolean isCoolingDown = redisTemplate.hasKey(key);

// if (Boolean.TRUE.equals(isCoolingDown)) {
// // Lấy số giây còn lại để báo cho người dùng
// Long expire = redisTemplate.getExpire(key, TimeUnit.SECONDS);
// throw new RateLimitExceededException("Vui lòng đợi " + expire + " giây trước
// khi yêu cầu mã mới.");
// }

// // 2. Nếu chưa bị khóa -> Đặt khóa 60 giây
// redisTemplate.opsForValue().set(key, "LOCKED", 60, TimeUnit.SECONDS);
// }
// }