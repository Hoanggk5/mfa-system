package com.mfasystem.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.mfasystem.dto.ApiResponse;
import com.mfasystem.dto.LoginRequest;
import com.mfasystem.dto.LoginResponse;
// import com.mfasystem.dto.MfaVerifyRequest;

import com.mfasystem.dto.RegisterRequest;
import com.mfasystem.dto.VerifyLoginRequest;
import com.mfasystem.dto.VerifyRequest;
import com.mfasystem.model.User;
import com.mfasystem.service.LoginRateLimiterService;
import com.mfasystem.service.MfaService;
import com.mfasystem.service.UserService;
import com.mfasystem.util.HttpRequestUtils;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

/**
 * Authentication Controller - handles user registration, login, and MFA
 * verification.
 * All exceptions are handled by GlobalExceptionHandler for centralized error
 * handling.
 */
@RestController
@RequestMapping("/api/auth")
@CrossOrigin(origins = "*")
@RequiredArgsConstructor
@Slf4j
public class AuthController {

    private final UserService userService;
    private final LoginRateLimiterService rateLimiterService;
    private final MfaService mfaService;

    /**
     * Register a new user with email or phone number.
     * An OTP will be sent to verify the email/phone.
     * 
     * @param req RegisterRequest containing username, email/phone, full name, and
     *            password
     * @return ApiResponse with success message, exception handled by
     *         GlobalExceptionHandler
     */
    // 👉 Sửa 1: Thay chữ <Void> thành <Map<String, Long>>
    @PostMapping("/register")
    public ResponseEntity<ApiResponse<Map<String, Long>>> register(@Valid @RequestBody RegisterRequest req) {

        // 👉 Sửa 2: Hứng lấy cái User vừa được tạo từ Service
        User savedUser = userService.registerUser(req);

        // 👉 Sửa 3: Nhét ID của user đó vào một cái Map để gửi về Frontend
        Map<String, Long> responseData = new HashMap<>();
        responseData.put("userId", savedUser.getId());

        return ResponseEntity.ok(ApiResponse.success("OTP has been sent to your email", responseData));
    }

    /**
     * Verify user email with OTP.
     * 
     * @param req VerifyRequest containing userId and OTP
     * @return ApiResponse with success message
     */
    @PostMapping("/verify-email")
    public ResponseEntity<ApiResponse<Void>> verifyEmail(@Valid @RequestBody VerifyRequest req) {
        log.info("Email verification request for user ID: {}", req.getUserId());
        userService.verifyUserEmail(req.getUserId(), req.getOtp());
        return ResponseEntity.ok(ApiResponse.success("Account activated successfully"));
    }

    /**
     * Login with username/email and password.
     * If MFA is enabled, returns sessionToken and OTP will be sent.
     * If MFA is disabled, returns accessToken immediately.
     * 
     * Rate limiting is applied per IP address to prevent brute force attacks.
     * 
     * @param req         LoginRequest with username/email and password
     * @param httpRequest for extracting client IP address
     * @return ApiResponse with LoginResponse containing tokens
     */
    @PostMapping("/login")
    public ResponseEntity<ApiResponse<LoginResponse>> login(@Valid @RequestBody LoginRequest req,
            HttpServletRequest httpRequest) {

        // Check rate limiting by IP address
        String clientIp = HttpRequestUtils.getClientIp(httpRequest);
        var rateLimitResult = rateLimiterService.check(clientIp);

        if (!rateLimitResult.isAllowed()) {
            log.warn("Rate limit exceeded for IP: {}", clientIp);
            return ResponseEntity.status(HttpStatus.TOO_MANY_REQUESTS)
                    .body(ApiResponse.error(
                            "Too many login attempts. Please wait " + rateLimitResult.getRetryAfterSeconds()
                                    + " seconds",
                            null));
        }

        log.info("Login attempt for user: {}", req.getUsernameOrEmail());
        LoginResponse response = userService.login(req, httpRequest);
        return ResponseEntity.ok(ApiResponse.success("Login successful", response));
    }

    /**
     * Verify MFA token (OTP).
     * 
     * @param req         MfaVerifyRequest containing userId, sessionToken and OTP
     * @param httpRequest for logging request details
     * @return ApiResponse with accessToken when MFA verification succeeds
     */
    // @PostMapping("/verify-mfa")
    // public ResponseEntity<ApiResponse<MfaVerifyResponse>> verifyMfa(
    // @Valid @RequestBody MfaVerifyRequest req,
    // HttpServletRequest httpRequest) {

    // log.info("MFA verification request received");
    // MfaVerifyResponse response = userService.verifyMfa(req, httpRequest);
    // return ResponseEntity.ok(ApiResponse.success("MFA verified successfully",
    // response));
    // }

    @PostMapping("/verify-login-otp")
    public ResponseEntity<?> verifyLoginOtp(@RequestBody VerifyLoginRequest request, HttpServletRequest httpRequest) {
        LoginResponse response = userService.verifyLoginOtp(request, httpRequest);
        return ResponseEntity.ok(ApiResponse.success("Xác thực thành công", response));
    }

    /**
     * Verify OTP when user failed login 5 times in a row.
     * This endpoint is called after user receives requiresMfaVerification = true
     * from login endpoint.
     * 
     * @param request     VerifyLoginRequest containing mfaVerificationSessionToken
     *                    and OTP
     * @param httpRequest for logging
     * @return ApiResponse with accessToken and refreshToken
     */
    @PostMapping("/verify-failed-attempts-otp")
    public ResponseEntity<?> verifyFailedAttemptsOtp(@RequestBody VerifyLoginRequest request,
            HttpServletRequest httpRequest) {
        log.info("Verifying OTP for failed login attempts");
        LoginResponse response = userService.verifyFailedAttemptsOtp(request, httpRequest);
        return ResponseEntity.ok(ApiResponse.success("Xác minh thành công - Tài khoản đã được mở khóa", response));
    }
}
