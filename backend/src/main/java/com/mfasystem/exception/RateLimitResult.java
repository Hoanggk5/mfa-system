package com.mfasystem.exception;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class RateLimitResult {
    private boolean allowed;
    private int remainingAttempts;
    private long retryAfterSeconds;
}