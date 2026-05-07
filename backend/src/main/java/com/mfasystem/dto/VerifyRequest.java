package com.mfasystem.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Email verification request DTO.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class VerifyRequest {

    @NotNull(message = "User ID is required")
    private Long userId;

    @NotBlank(message = "OTP is required")
    @Size(min = 6, max = 6, message = "OTP must be exactly 6 digits")
    private String otp;
}