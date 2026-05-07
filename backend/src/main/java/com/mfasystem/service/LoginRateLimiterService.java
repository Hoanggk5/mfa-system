package com.mfasystem.service;

import org.springframework.stereotype.Service;

import com.mfasystem.exception.RateLimitResult;

import java.util.concurrent.ConcurrentHashMap;

@Service
public class LoginRateLimiterService {

    // Lõi của hệ thống: Lưu trữ [IP] -> [Lịch sử số lần thử]
    // ConcurrentHashMap đảm bảo an toàn khi nhiều luồng (thread) truy cập cùng lúc
    private final ConcurrentHashMap<String, LoginAttempt> attemptsCache = new ConcurrentHashMap<>();

    // CẤU HÌNH ĐỒ ÁN: Tối đa 5 request mỗi 60 giây (1 phút)
    private final int MAX_REQUESTS_PER_MINUTE = 5;
    private final long WINDOW_TIME_MILLIS = 60000;

    public RateLimitResult check(String clientIp) {
        long currentTime = System.currentTimeMillis();

        LoginAttempt attempt = attemptsCache.computeIfAbsent(clientIp, k -> new LoginAttempt(currentTime));

        long elapsed = currentTime - attempt.startTime;

        // Reset sau 1 phút
        if (elapsed > WINDOW_TIME_MILLIS) {
            attempt.startTime = currentTime;
            attempt.count = 1;
            return new RateLimitResult(true, MAX_REQUESTS_PER_MINUTE - 1, 0);
        }

        // Nếu chưa vượt giới hạn
        if (attempt.count < MAX_REQUESTS_PER_MINUTE) {
            attempt.count++;
            return new RateLimitResult(true,
                    MAX_REQUESTS_PER_MINUTE - attempt.count,
                    0);
        }

        // Nếu bị block
        long retryAfter = (WINDOW_TIME_MILLIS - elapsed) / 1000;

        return new RateLimitResult(false, 0, retryAfter);
    }

    // Lớp nội bộ để lưu trữ trạng thái của mỗi IP
    private static class LoginAttempt {
        long startTime;
        int count;

        LoginAttempt(long startTime) {
            this.startTime = startTime;
            this.count = 1;
        }
    }
}