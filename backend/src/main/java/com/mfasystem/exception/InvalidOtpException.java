package com.mfasystem.exception;

/**
 * Thrown when OTP verification fails (invalid or expired)
 */
public class InvalidOtpException extends RuntimeException {

    public InvalidOtpException(String message) {
        super(message);
    }
}
