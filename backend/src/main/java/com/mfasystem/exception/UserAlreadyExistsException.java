package com.mfasystem.exception;

/**
 * Thrown when attempting to register a user with existing username or email
 */
public class UserAlreadyExistsException extends RuntimeException {

    public UserAlreadyExistsException(String message) {
        super(message);
    }
}
