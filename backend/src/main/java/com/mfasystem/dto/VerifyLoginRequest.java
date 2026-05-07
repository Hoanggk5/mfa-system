package com.mfasystem.dto;

import lombok.Data;

@Data
public class VerifyLoginRequest {
    private String otpCode;
    private String sessionToken; // Token tạm từ bước login
    private String deviceFingerprint;
}
