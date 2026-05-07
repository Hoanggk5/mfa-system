// package com.mfasystem.dto;

// import jakarta.validation.constraints.NotBlank;
// import jakarta.validation.constraints.Size;
// import lombok.AllArgsConstructor;
// import lombok.Data;
// import lombok.NoArgsConstructor;

// /**
// * MFA verification request DTO.
// */
// @Data
// @NoArgsConstructor
// @AllArgsConstructor
// public class MfaVerifyRequest {

// @NotBlank(message = "Session token is required")
// private String sessionToken;

// @NotBlank(message = "MFA code is required")
// @Size(min = 6, max = 6, message = "MFA code must be exactly 6 digits")
// private String mfaCode;

// private String deviceFingerprint;

// }