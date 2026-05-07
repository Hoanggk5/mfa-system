package com.mfasystem.dto;

import com.mfasystem.model.Role;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LoginResponse {
    private Long userId;
    private String username;
    private String email;
    private String fullName;
    private Role role;
    private boolean mfaEnabled;

    // nếu MFA OFF
    private String accessToken;
    private String refreshToken;

    // nếu MFA ON
    private String sessionToken;

    // Nếu sai mật khẩu 5 lần liên tiếp - cần xác minh MFA
    private boolean requiresMfaVerification;
    private String mfaVerificationSessionToken;
}