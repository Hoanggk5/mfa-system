package com.mfasystem.service;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;

import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestTemplate;

import com.mfasystem.config.PasswordEncoder;
import com.mfasystem.dto.LoginRequest;
import com.mfasystem.dto.LoginResponse;
// import com.mfasystem.dto.MfaVerifyRequest;

import com.mfasystem.dto.RegisterRequest;
import com.mfasystem.dto.RiskResponseDto;
import com.mfasystem.dto.VerifyLoginRequest;
import com.mfasystem.exception.InvalidOtpException;
import com.mfasystem.exception.OtpException;
import com.mfasystem.exception.ResourceNotFoundException;
import com.mfasystem.exception.UserAlreadyExistsException;
import com.mfasystem.model.LoginLog;
import com.mfasystem.model.User;
import com.mfasystem.repository.UserRepository;
import com.mfasystem.security.jwt.JwtTokenProvider;
import com.mfasystem.util.DeviceUtils;
import com.mfasystem.util.HttpRequestUtils;

import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import ua_parser.Parser;
import ua_parser.Client;

/**
 * User Service - handles business logic for user registration, login, and MFA
 * verification.
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class UserService {

    private final LoginLogService loginLogService;
    private final UserRepository userRepository;
    private final MfaService mfaService;
    private final EmailService emailService;
    private final JwtTokenProvider tokenProvider;
    private final UserSessionService userSessionService;
    private final TrustedDeviceService trustedDeviceService;

    // @Transactional
    // public User registerUser(RegisterRequest request) {
    // String email = request.getEmail();
    // String phone = request.getPhone();

    // if (email == null && phone == null) {
    // throw new IllegalArgumentException("Either email or phone number is
    // required");
    // }

    // log.info("Registering user with username: {}", request.getUsername());

    // if (userRepository.existsByUsername(request.getUsername())) {
    // throw new UserAlreadyExistsException("Username '" + request.getUsername() +
    // "' already exists");
    // }

    // if (userRepository.existsByEmail(request.getEmail())) {
    // throw new UserAlreadyExistsException("Email '" + request.getEmail() + "'
    // already exists");
    // }

    // User user = new User();
    // user.setUsername(request.getUsername());
    // user.setEmail(request.getEmail());
    // user.setFullName(request.getFullName());
    // user.setPasswordHash(PasswordEncoder.encode(request.getPassword()));
    // user.setActive(false); // Not active until email verified

    // User savedUser = userRepository.save(user);
    // log.info("User registered with ID: {}", savedUser.getId());

    // String otp = mfaService.generateOtp(savedUser.getId());
    // emailService.sendOtp(savedUser.getEmail(), otp);
    // log.info("OTP sent to email: {}", savedUser.getEmail());

    // return savedUser;
    // }

    // @Transactional
    // public void verifyUserEmail(Long userId, String otp) {
    // log.info("Verifying email for user ID: {}", userId);

    // boolean valid = mfaService.verifyOtp(userId, otp);
    // if (!valid) {
    // throw new InvalidOtpException("Invalid or expired OTP");
    // }

    // User user = userRepository.findById(userId)
    // .orElseThrow(() -> new ResourceNotFoundException("User with ID " + userId + "
    // not found"));
    // user.setActive(true);
    // userRepository.save(user);
    // log.info("User email verified and activated: {}", userId);
    // }
    @Transactional
    public User registerUser(RegisterRequest request) {
        String email = request.getEmail();
        String phone = request.getPhone();

        if (email == null && phone == null) {
            throw new IllegalArgumentException("Either email or phone number is required");
        }

        log.info("Registering user with username: {}", request.getUsername());

        // ==========================================
        // 1. KIỂM TRA BẢO VỆ EMAIL UNIQUE
        // ==========================================
        Optional<User> existingEmailOpt = userRepository.findByEmail(email);
        if (existingEmailOpt.isPresent()) {
            if (existingEmailOpt.get().isActive()) {
                throw new UserAlreadyExistsException("Email '" + email + "' already exists");
            } else {
                // Email đang bị treo bởi một phiên đăng ký dở dang khác -> Xóa dọn rác để
                // nhường Email
                userRepository.delete(existingEmailOpt.get());
                userRepository.flush(); // Bắt buộc flush để tránh lỗi Unique Constraint khi lưu ở dưới
            }
        }

        // ==========================================
        // 2. KIỂM TRA BẢO VỆ USERNAME (LUẬT 15 PHÚT)
        // ==========================================
        Optional<User> existingUserOpt = userRepository.findByUsername(request.getUsername());

        if (existingUserOpt.isPresent()) {
            User existingUser = existingUserOpt.get();

            // Đã kích hoạt -> Chặn đứng
            if (existingUser.isActive()) {
                throw new UserAlreadyExistsException("Username '" + request.getUsername() + "' already exists");
            }

            // Chưa kích hoạt
            if (existingUser.getEmail().equals(email)) {
                // CHÍNH CHỦ ĐỔI Ý / YÊU CẦU LẠI OTP
                log.info("Chính chủ {} đang yêu cầu cấp lại OTP...", request.getUsername());
                existingUser.setFullName(request.getFullName());
                existingUser.setPasswordHash(PasswordEncoder.encode(request.getPassword()));
                existingUser.setCreatedAt(LocalDateTime.now()); // Reset lại thời gian để gia hạn 15 phút

                User savedUser = userRepository.save(existingUser);

                String otp = mfaService.generateOtp(savedUser.getId());
                emailService.sendOtp(savedUser.getEmail(), otp);
                log.info("Resent OTP to email: {}", savedUser.getEmail());

                return savedUser;
            } else {
                // người khac cố tình đăng ký username này với email khác -> Áp dụng luật 15
                // phút
                LocalDateTime reservationExpiry = existingUser.getCreatedAt().plusMinutes(15);

                if (LocalDateTime.now().isBefore(reservationExpiry)) {
                    throw new UserAlreadyExistsException(
                            "Username '" + request.getUsername() + "' is currently reserved. Please try again later!");
                } else {
                    // QUÁ 15 PHÚT -> Cho phép ghi đè (Cướp tên hợp lệ)
                    log.info("Reservation expired. Overwriting user {}...", request.getUsername());
                    existingUser.setFullName(request.getFullName());
                    existingUser.setEmail(email);
                    existingUser.setPasswordHash(PasswordEncoder.encode(request.getPassword()));
                    existingUser.setCreatedAt(LocalDateTime.now()); // Reset lại thời gian để bắt đầu đếm 15 phút mới

                    User savedUser = userRepository.save(existingUser);

                    String otp = mfaService.generateOtp(savedUser.getId());
                    emailService.sendOtp(savedUser.getEmail(), otp);
                    log.info("OTP sent to new email: {}", savedUser.getEmail());

                    return savedUser;
                }
            }
        }

        // ==========================================
        // 3. KỊCH BẢN BÌNH THƯỜNG (USER MỚI 100%)
        // ==========================================
        User user = new User();
        user.setUsername(request.getUsername());
        user.setEmail(email);
        user.setFullName(request.getFullName());
        user.setPasswordHash(PasswordEncoder.encode(request.getPassword()));
        user.setActive(false); // Not active until email verified
        user.setCreatedAt(LocalDateTime.now()); // Gắn thời gian khởi tạo để làm mốc tính 15 phút

        User savedUser = userRepository.save(user);
        log.info("User registered with ID: {}", savedUser.getId());

        String otp = mfaService.generateOtp(savedUser.getId());
        emailService.sendOtp(savedUser.getEmail(), otp);
        log.info("OTP sent to email: {}", savedUser.getEmail());

        return savedUser;
    }

    @Transactional
    public void verifyUserEmail(Long userId, String otp) {
        log.info("Verifying email for user ID: {}", userId);

        boolean valid = mfaService.verifyOtp(userId, otp);
        if (!valid) {
            throw new InvalidOtpException("Invalid or expired OTP");
        }

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User with ID " + userId + " not found"));

        user.setActive(true);
        userRepository.save(user);
        log.info("User email verified and activated: {}", userId);
    }

    // @Transactional(noRollbackFor = RuntimeException.class)
    // public LoginResponse login(LoginRequest request, HttpServletRequest
    // httpServletRequest) {

    // log.info("Login attempt: {}", request.getUsernameOrEmail());

    // // 1. Find user
    // User user = userRepository.findByUsername(request.getUsernameOrEmail())
    // .or(() -> userRepository.findByEmail(request.getUsernameOrEmail()))
    // .orElseThrow(() -> new ResourceNotFoundException("User not found"));

    // // 2. Check account status
    // if (!user.isActive())
    // throw new IllegalArgumentException("Account inactive");
    // if (user.isLocked())
    // throw new IllegalArgumentException("Account locked");

    // // 3. Check password
    // if (!PasswordEncoder.matches(request.getPassword(), user.getPasswordHash()))
    // {
    // loginLogService.processAndSaveLog(user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.FAILED, httpServletRequest);
    // throw new BadCredentialsException("Invalid password");
    // }

    // // ==============================
    // // 4. CALL AI RISK ENGINE
    // // ==============================
    // String currentIp = HttpRequestUtils.getClientIp(httpServletRequest);

    // Map<String, Object> aiRequest = new HashMap<>();
    // aiRequest.put("user_id", user.getId());
    // aiRequest.put("hour_of_day", LocalDateTime.now().getHour());
    // aiRequest.put("is_new_device",
    // !loginLogService.isTrustedDevice(user.getId(),
    // request.getDeviceFingerprint()));
    // aiRequest.put("fail_attempts",
    // loginLogService.countRecentFailures(user.getId()));
    // aiRequest.put("is_new_ip",
    // !loginLogService.isKnownIp(user.getId(), currentIp));

    // RestTemplate restTemplate = new RestTemplate();

    // RiskResponseDto aiRisk;
    // try {
    // aiRisk = restTemplate.postForObject(
    // "http://localhost:8000/api/ai/calculate-risk",
    // aiRequest,
    // RiskResponseDto.class);
    // } catch (Exception e) {
    // log.error("AI offline");
    // aiRisk = new RiskResponseDto();
    // aiRisk.setRisk_level("MEDIUM");
    // aiRisk.setRisk_score(50);
    // aiRisk.setAnalysis_reasons(List.of("AI offline fallback"));
    // }

    // // ==============================
    // // 5. DECISION (AI ONLY SOURCE OF TRUTH)
    // // ==============================
    // LoginResponse.LoginResponseBuilder builder = LoginResponse.builder()
    // .userId(user.getId())
    // .username(user.getUsername())
    // .email(user.getEmail())
    // .fullName(user.getFullName())
    // .role(user.getRole())
    // .mfaEnabled(user.isMfaEnabled());

    // String sessionId = java.util.UUID.randomUUID().toString();

    // if ("LOW".equals(aiRisk.getRisk_level())) {

    // // LOGIN THẲNG
    // userSessionService.createSession(
    // user.getId(),
    // sessionId,
    // request.getDeviceFingerprint(),
    // DeviceUtils.getDeviceName(httpServletRequest),
    // currentIp,
    // "Unknown",
    // httpServletRequest.getHeader("User-Agent"));

    // builder.accessToken(tokenProvider.generateAccessToken(user, sessionId));

    // loginLogService.saveLogWithAiResult(
    // user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.SUCCESS,
    // aiRisk.getRisk_score(),
    // aiRisk.is_anomaly(),
    // String.join(", ", aiRisk.getAnalysis_reasons()),
    // httpServletRequest);

    // } else if ("MEDIUM".equals(aiRisk.getRisk_level())) {

    // // ✅ KIỂM TRA: Nếu là thiết bị tin tưởng → bỏ qua MFA
    // boolean isDeviceTrusted = loginLogService.isTrustedDevice(user.getId(),
    // request.getDeviceFingerprint());

    // if (isDeviceTrusted) {
    // log.info("Device is trusted, skipping MFA challenge for user {}",
    // user.getId());

    // // Cấp access token ngay không cần MFA
    // userSessionService.createSession(
    // user.getId(),
    // sessionId,
    // request.getDeviceFingerprint(),
    // DeviceUtils.getDeviceName(httpServletRequest),
    // currentIp,
    // "Unknown",
    // httpServletRequest.getHeader("User-Agent"));

    // builder.accessToken(tokenProvider.generateAccessToken(user, sessionId));

    // loginLogService.saveLogWithAiResult(
    // user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.SUCCESS,
    // aiRisk.getRisk_score(),
    // aiRisk.is_anomaly(),
    // String.join(", ", aiRisk.getAnalysis_reasons()),
    // httpServletRequest);
    // } else {
    // // Thiết bị lạ → yêu cầu MFA
    // builder.sessionToken(tokenProvider.generateMfaSessionToken(user));

    // if (user.isMfaEnabled()) {
    // log.info("Require TOTP");
    // } else {
    // String otp = mfaService.generateOtp(user.getId());
    // emailService.sendOtp(user.getEmail(), otp);
    // }

    // loginLogService.saveLogWithAiResult(
    // user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.MFA_CHALLENGE,
    // aiRisk.getRisk_score(),
    // aiRisk.is_anomaly(),
    // String.join(", ", aiRisk.getAnalysis_reasons()),
    // httpServletRequest);
    // }

    // } else {

    // // BLOCK
    // loginLogService.saveLogWithAiResult(
    // user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.BLOCKED,
    // aiRisk.getRisk_score(),
    // true,
    // "AI BLOCKED",
    // httpServletRequest);

    // throw new IllegalArgumentException("Access blocked due to high risk");
    // }

    // return builder.build();
    // }
    @Transactional(noRollbackFor = RuntimeException.class)
    public LoginResponse login(LoginRequest request, HttpServletRequest httpServletRequest) {

        log.info("Login attempt: {}", request.getUsernameOrEmail());

        // 1. Find user
        User user = userRepository.findByUsername(request.getUsernameOrEmail())
                .or(() -> userRepository.findByEmail(request.getUsernameOrEmail()))
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        // 2. Check account
        if (!user.isActive())
            throw new IllegalArgumentException("Account inactive");
        if (user.isLocked())
            throw new IllegalArgumentException("Account locked");

        // 3. Check password
        if (!PasswordEncoder.matches(request.getPassword(), user.getPasswordHash())) {
            loginLogService.processAndSaveLog(user.getId(), request.getDeviceFingerprint(),
                    LoginLog.Status.FAILED, httpServletRequest);

            // ⚠️ THAY ĐỔI: Kiểm tra failCount sau lần sai này
            User updatedUser = userRepository.findById(user.getId()).orElse(user);

            // Nếu đã sai 5 lần liên tiếp → bắt xác minh MFA thay vì throw error
            if (updatedUser.getFailCount() >= 5) {
                log.warn("User {} exceeded 5 failed login attempts - requiring MFA verification", user.getId());

                // Gửi OTP
                String otp = mfaService.generateOtp(user.getId());
                emailService.sendOtp(user.getEmail(), otp);

                // Trả về response yêu cầu xác minh MFA
                return LoginResponse.builder()
                        .userId(user.getId())
                        .username(user.getUsername())
                        .email(user.getEmail())
                        .fullName(user.getFullName())
                        .role(user.getRole())
                        .requiresMfaVerification(true)
                        .sessionToken(tokenProvider.generateMfaSessionToken(user)) // ✅ FIX
                        .mfaVerificationSessionToken(tokenProvider.generateMfaSessionToken(user)) // Bổ sung cho đúng
                                                                                                  // chuẩn DTO
                        .build();
            }

            throw new BadCredentialsException("Invalid password");
        }

        // ==============================
        // 4. PREPARE AI DATA
        // ==============================
        String ip = HttpRequestUtils.getClientIp(httpServletRequest);

        // Fix IPv6 localhost
        if ("0:0:0:0:0:0:0:1".equals(ip)) {
            ip = "127.0.0.1";
        }

        Map<String, Object> aiRequest = new HashMap<>();
        aiRequest.put("user_id", user.getId());
        aiRequest.put("hour_of_day", LocalDateTime.now().getHour());
        aiRequest.put("is_new_device",
                !loginLogService.isTrustedDevice(user.getId(), request.getDeviceFingerprint()));
        aiRequest.put("fail_attempts",
                loginLogService.countRecentFailures(user.getId()));
        aiRequest.put("is_new_ip",
                !loginLogService.isKnownIp(user.getId(), ip));

        log.info("AI INPUT: {}", aiRequest);

        // ==============================
        // 5. CALL AI
        // ==============================
        RestTemplate restTemplate = new RestTemplate();
        RiskResponseDto aiRisk;

        try {
            aiRisk = restTemplate.postForObject(
                    "http://localhost:8000/api/ai/calculate-risk",
                    aiRequest,
                    RiskResponseDto.class);
        } catch (Exception e) {
            log.error("AI offline");
            aiRisk = new RiskResponseDto();
            aiRisk.setRisk_level("MEDIUM");
            aiRisk.setRisk_score(50);
            aiRisk.setAnalysis_reasons(List.of("AI fallback"));
        }

        log.info("AI RESULT: {}", aiRisk);

        // ==============================
        // 6. BUILD RESPONSE
        // ==============================
        LoginResponse.LoginResponseBuilder builder = LoginResponse.builder()
                .userId(user.getId())
                .username(user.getUsername())
                .email(user.getEmail())
                .fullName(user.getFullName())
                .role(user.getRole())
                .mfaEnabled(user.isMfaEnabled());

        String sessionId = UUID.randomUUID().toString();

        // ==============================
        // 7. DECISION ENGINE
        // ==============================

        // ✅ LOW → LOGIN THẲNG
        if ("LOW".equals(aiRisk.getRisk_level())) {

            userSessionService.createSession(
                    user.getId(),
                    sessionId,
                    request.getDeviceFingerprint(),
                    DeviceUtils.getDeviceName(httpServletRequest),
                    ip,
                    "Unknown",
                    httpServletRequest.getHeader("User-Agent"));

            builder.accessToken(tokenProvider.generateAccessToken(user, sessionId));

            loginLogService.saveLogWithAiResult(
                    user.getId(),
                    request.getDeviceFingerprint(),
                    LoginLog.Status.SUCCESS,
                    aiRisk.getRisk_score(),
                    aiRisk.is_anomaly(),
                    String.join(", ", aiRisk.getAnalysis_reasons()),
                    httpServletRequest);
        }

        // ⚠️ MEDIUM → CHECK TRUSTED DEVICE FIRST
        else if ("MEDIUM".equals(aiRisk.getRisk_level())) {

            // ✅ CHECK: Nếu là thiết bị tin tưởng → bỏ qua MFA
            boolean isDeviceTrusted = trustedDeviceService.isDeviceTrusted(
                    user.getId(),
                    request.getDeviceFingerprint());

            if (isDeviceTrusted) {
                log.info("MEDIUM risk but trusted device → bypass multi-factor authentication (MFA).");

                // Cấp access token ngay không cần MFA
                userSessionService.createSession(
                        user.getId(),
                        sessionId,
                        request.getDeviceFingerprint(),
                        DeviceUtils.getDeviceName(httpServletRequest),
                        ip,
                        "Unknown",
                        httpServletRequest.getHeader("User-Agent"));

                builder.accessToken(tokenProvider.generateAccessToken(user, sessionId));

                loginLogService.saveLogWithAiResult(
                        user.getId(),
                        request.getDeviceFingerprint(),
                        LoginLog.Status.SUCCESS,
                        aiRisk.getRisk_score(),
                        aiRisk.is_anomaly(),
                        "MEDIUM RISK but trusted device",
                        httpServletRequest);
            } else {
                // Thiết bị lạ → yêu cầu MFA
                log.info("Medium risk and unfamiliar device → require MFA");
                builder.requiresMfaVerification(true);
                builder.sessionToken(tokenProvider.generateMfaSessionToken(user));

                if (user.isMfaEnabled()) {
                    log.info("MEDIUM → Require TOTP");
                } else {
                    String otp = mfaService.generateOtp(user.getId());
                    emailService.sendOtp(user.getEmail(), otp);
                }

                // ✅ IMPORTANT: Thiết bị lạ cần MFA → lúc nào cũng tạo cảnh báo (isAnomaly =
                // true)
                loginLogService.saveLogWithAiResult(
                        user.getId(),
                        request.getDeviceFingerprint(),
                        LoginLog.Status.MFA_CHALLENGE,
                        aiRisk.getRisk_score(),
                        true, // 🔥 Force isAnomaly = true để cảnh báo hiển thị trên frontend
                        "MEDIUM RISK - Unfamiliar Device",
                        httpServletRequest);
            }
        }

        // 🔥 HIGH → CHECK TRUSTED DEVICE (ALLOW BYPASS IF TRUSTED)
        else if ("HIGH".equals(aiRisk.getRisk_level())) {

            // ✅ CHECK: Nếu là thiết bị tin tưởng → bỏ qua MFA
            boolean isDeviceTrusted = trustedDeviceService.isDeviceTrusted(
                    user.getId(),
                    request.getDeviceFingerprint());

            if (isDeviceTrusted) {
                log.warn("HIGH risk but device trusted → skip MFA");

                // Cấp access token ngay không cần MFA
                userSessionService.createSession(
                        user.getId(),
                        sessionId,
                        request.getDeviceFingerprint(),
                        DeviceUtils.getDeviceName(httpServletRequest),
                        ip,
                        "Unknown",
                        httpServletRequest.getHeader("User-Agent"));

                builder.accessToken(tokenProvider.generateAccessToken(user, sessionId));

                loginLogService.saveLogWithAiResult(
                        user.getId(),
                        request.getDeviceFingerprint(),
                        LoginLog.Status.SUCCESS,
                        aiRisk.getRisk_score(),
                        aiRisk.is_anomaly(),
                        "HIGH RISK but trusted device",
                        httpServletRequest);
            } else {
                // Thiết bị lạ → yêu cầu MFA BẮT BUỘC
                log.warn("HIGH RISK → FORCE MFA");

                builder.sessionToken(tokenProvider.generateMfaSessionToken(user));

                if (user.isMfaEnabled()) {
                    log.info("Require TOTP (HIGH)");
                } else {
                    String otp = mfaService.generateOtp(user.getId());
                    emailService.sendOtp(user.getEmail(), otp);
                }

                // ✅ HIGH risk + unfamiliar device → always alert
                loginLogService.saveLogWithAiResult(
                        user.getId(),
                        request.getDeviceFingerprint(),
                        LoginLog.Status.MFA_CHALLENGE,
                        aiRisk.getRisk_score(),
                        true, // 🔥 Force isAnomaly = true for HIGH risk
                        "HIGH RISK - Unfamiliar Device - MFA Required",
                        httpServletRequest);
            }
        }

        // 🚨 CRITICAL → BLOCK
        else {

            loginLogService.saveLogWithAiResult(
                    user.getId(),
                    request.getDeviceFingerprint(),
                    LoginLog.Status.BLOCKED,
                    aiRisk.getRisk_score(),
                    true,
                    "CRITICAL RISK → BLOCKED",
                    httpServletRequest);

            throw new IllegalArgumentException("Access blocked due to critical risk");
        }

        return builder.build();
    }
    // @Transactional(noRollbackFor = RuntimeException.class)
    // public LoginResponse login(LoginRequest request, HttpServletRequest
    // httpServletRequest) {

    // log.info("User login attempt with username or email: {}",
    // request.getUsernameOrEmail());

    // // 1. Find user by username or email
    // User user = userRepository.findByUsername(request.getUsernameOrEmail())
    // .or(() -> userRepository.findByEmail(request.getUsernameOrEmail()))
    // .orElseThrow(() -> {
    // loginLogService.processAndSaveLog(null, request.getDeviceFingerprint(),
    // LoginLog.Status.FAILED,
    // httpServletRequest);
    // return new ResourceNotFoundException("User not found");
    // });

    // // 2. Check if account is active
    // if (!user.isActive()) {
    // loginLogService.processAndSaveLog(user.getId(),
    // request.getDeviceFingerprint(), LoginLog.Status.BLOCKED,
    // httpServletRequest);
    // throw new IllegalArgumentException("Account is not activated. Please check
    // your email.");
    // }

    // // 3. Check if account is locked
    // if (user.isLocked()) {
    // loginLogService.processAndSaveLog(user.getId(),
    // request.getDeviceFingerprint(), LoginLog.Status.BLOCKED,
    // httpServletRequest);
    // throw new IllegalArgumentException("Account is locked. Reason: " +
    // user.getLockedReason());
    // }

    // // 4. Verify password
    // if (!PasswordEncoder.matches(request.getPassword(), user.getPasswordHash()))
    // {
    // loginLogService.processAndSaveLog(user.getId(),
    // request.getDeviceFingerprint(), LoginLog.Status.FAILED,
    // httpServletRequest);
    // throw new BadCredentialsException("Invalid password");
    // }

    // log.info("User credentials verified successfully. User ID: {}",
    // user.getId());

    // // 5. Kiểm tra thiết bị tin cậy
    // boolean isTrustedDevice = loginLogService.isTrustedDevice(
    // user.getId(),
    // request.getDeviceFingerprint());

    // // 6. Build response
    // LoginResponse.LoginResponseBuilder responseBuilder = LoginResponse.builder()
    // .userId(user.getId())
    // .username(user.getUsername())
    // .email(user.getEmail())
    // .fullName(user.getFullName())
    // .role(user.getRole())
    // .mfaEnabled(user.isMfaEnabled());

    // boolean isMfaBypassValid = loginLogService.isMfaBypassValid(
    // user.getId(),
    // request.getDeviceFingerprint());

    // if (isMfaBypassValid) {
    // // ✅ MÁY QUEN → VÀO THẲNG → ĐÂY LÀ LÚC TẠO SESSION
    // log.info("Trusted device. Skipping MFA. User ID: {}", user.getId());

    // // --- BẮT ĐẦU PHẦN BỔ SUNG KHAI SINH SESSION ---
    // String ipAddress = HttpRequestUtils.getClientIp(httpServletRequest);
    // String userAgent = httpServletRequest.getHeader("User-Agent");
    // String deviceName = DeviceUtils.getDeviceName(httpServletRequest);
    // String location = "Chưa xác định"; // Nếu có tích hợp GeoIP thì gọi ở đây
    // String sessionId = java.util.UUID.randomUUID().toString();

    // // Lưu Session vào Database & Redis
    // userSessionService.createSession(
    // user.getId(),
    // sessionId,
    // request.getDeviceFingerprint(),
    // deviceName,
    // ipAddress,
    // location,
    // userAgent);
    // // --- KẾT THÚC PHẦN BỔ SUNG ---

    // // 👉 Truyền sessionId vào Token để Filter phía sau có thể check
    // String accessToken = tokenProvider.generateAccessToken(user, sessionId);
    // responseBuilder.accessToken(accessToken);

    // loginLogService.processAndSaveLog(
    // user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.SUCCESS,
    // httpServletRequest);

    // } else {
    // // ❗ MÁY LẠ HOẶC HẾT HẠN 5 NGÀY → BẮT NHẬP OTP
    // // (Chưa tạo Session ở đây vì user chưa xác thực xong MFA)

    // String sessionToken = tokenProvider.generateMfaSessionToken(user);
    // responseBuilder.sessionToken(sessionToken);

    // if (user.isMfaEnabled()) {
    // // 🔐 Google Authenticator
    // log.info("MFA enabled → require TOTP. User ID: {}", user.getId());
    // } else {
    // // 📧 Email OTP
    // log.info("Untrusted device → sending Email OTP. User ID: {}", user.getId());
    // String otp = mfaService.generateOtp(user.getId());
    // emailService.sendOtp(user.getEmail(), otp);
    // }

    // loginLogService.processAndSaveLog(
    // user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.MFA_CHALLENGE,
    // httpServletRequest);
    // }

    // return responseBuilder.build();
    // }
    // @Transactional(noRollbackFor = RuntimeException.class)
    // public LoginResponse login(LoginRequest request, HttpServletRequest
    // httpServletRequest) {

    // log.info("User login attempt with username or email: {}",
    // request.getUsernameOrEmail());

    // // 1. Find user by username or email
    // User user = userRepository.findByUsername(request.getUsernameOrEmail())
    // .or(() -> userRepository.findByEmail(request.getUsernameOrEmail()))
    // .orElseThrow(() -> {
    // loginLogService.processAndSaveLog(null, request.getDeviceFingerprint(),
    // LoginLog.Status.FAILED,
    // httpServletRequest);
    // return new ResourceNotFoundException("User not found");
    // });

    // // 2. Check if account is active
    // if (!user.isActive()) {

    // loginLogService.processAndSaveLog(user.getId(),
    // request.getDeviceFingerprint(), LoginLog.Status.BLOCKED,
    // httpServletRequest);
    // throw new IllegalArgumentException("Account is not activated. Please check
    // your email.");
    // }

    // // 3. Check if account is locked
    // if (user.isLocked()) {
    // loginLogService.processAndSaveLog(user.getId(),
    // request.getDeviceFingerprint(), LoginLog.Status.BLOCKED,
    // httpServletRequest);
    // throw new IllegalArgumentException("Account is locked. Reason: " +
    // user.getLockedReason());
    // }

    // // 4. Verify password
    // if (!PasswordEncoder.matches(request.getPassword(), user.getPasswordHash()))
    // {
    // loginLogService.processAndSaveLog(user.getId(),
    // request.getDeviceFingerprint(), LoginLog.Status.FAILED,
    // httpServletRequest);
    // throw new BadCredentialsException("Invalid password");
    // }

    // log.info("User credentials verified successfully. User ID: {}",
    // user.getId());

    // // =====================================================================
    // // 👉 BƯỚC 5 MỚI: KIỂM TRA THIẾT BỊ TIN CẬY (Đã refactor chuẩn)
    // // =====================================================================
    // boolean isTrustedDevice = loginLogService.isTrustedDevice(
    // user.getId(),
    // request.getDeviceFingerprint());

    // // 6. Build response
    // LoginResponse.LoginResponseBuilder responseBuilder = LoginResponse.builder()
    // .userId(user.getId())
    // .username(user.getUsername())
    // .email(user.getEmail())
    // .fullName(user.getFullName())
    // .role(user.getRole())
    // .mfaEnabled(user.isMfaEnabled());

    // boolean isMfaBypassValid = loginLogService.isMfaBypassValid(
    // user.getId(),
    // request.getDeviceFingerprint());

    // if (isMfaBypassValid) {
    // // ✅ Máy quen → vào thẳng
    // log.info("Trusted device. Skipping MFA. User ID: {}", user.getId());

    // String accessToken = tokenProvider.generateAccessToken(user);
    // responseBuilder.accessToken(accessToken);

    // loginLogService.processAndSaveLog(
    // user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.SUCCESS,
    // httpServletRequest);

    // } else {
    // // ❗ Máy lạ hoặc hết hạn 5 ngày

    // String sessionToken = tokenProvider.generateMfaSessionToken(user);
    // responseBuilder.sessionToken(sessionToken);

    // if (user.isMfaEnabled()) {
    // // 🔐 Google Authenticator
    // log.info("MFA enabled → require TOTP. User ID: {}", user.getId());

    // } else {
    // // 📧 Email OTP
    // log.info("Untrusted device → sending Email OTP. User ID: {}", user.getId());

    // String otp = mfaService.generateOtp(user.getId());
    // emailService.sendOtp(user.getEmail(), otp);
    // }

    // loginLogService.processAndSaveLog(
    // user.getId(),
    // request.getDeviceFingerprint(),
    // LoginLog.Status.MFA_CHALLENGE,
    // httpServletRequest);
    // }
    // return responseBuilder.build();
    // }

    @Transactional(noRollbackFor = RuntimeException.class)
    public LoginResponse verifyLoginOtp(VerifyLoginRequest request,
            HttpServletRequest httpServletRequest) {

        log.info("MFA verification attempt");

        Long userId = tokenProvider.getUserIdFromToken(
                request.getSessionToken(), "MFA_SESSION");

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        LoginLog.MfaMethod method = user.isMfaEnabled()
                ? LoginLog.MfaMethod.TOTP
                : LoginLog.MfaMethod.EMAIL;

        try {
            // ✅ KIỂM TRA MỞ KHÓA: Nếu sai pass 5 lần -> Bắt buộc kiểm tra Email OTP để mở
            // khóa
            if (user.getFailCount() >= 5) {
                log.info("Tài khoản đang tạm khóa (failCount >= 5). Xác minh bằng Email OTP...");
                mfaService.verifyOtp(userId, request.getOtpCode());

                // Xác minh thành công -> Reset số lần sai
                user.setFailCount(0);
                userRepository.save(user);
                method = LoginLog.MfaMethod.EMAIL; // Ghi log phương thức là EMAIL
            }
            // ✅ LUỒNG BÌNH THƯỜNG: Đăng nhập đúng pass nhưng yêu cầu MFA
            else if (user.isMfaEnabled()) {
                // ✅ KIỂM TRA: Nếu là thiết bị tin tưởng → bỏ qua TOTP
                boolean isDeviceTrusted = trustedDeviceService.isDeviceTrusted(userId, request.getDeviceFingerprint());

                if (!isDeviceTrusted) {
                    boolean valid = mfaService.verifyTotpLogin(userId, request.getOtpCode());
                    if (!valid) {
                        throw new OtpException("OTP_INVALID", "Mã TOTP không hợp lệ");
                    }
                } else {
                    log.info("Device trusted, skipping TOTP verification");
                }
            } else {
                mfaService.verifyOtp(userId, request.getOtpCode());
            }

        } catch (OtpException ex) {
            String errorCode = ex.getCode();

            if ("OTP_INVALID".equals(errorCode)) {
                loginLogService.incrementMfaFailAttempts(userId);
            } else if ("OTP_LOCKED".equals(errorCode)) {
                loginLogService.incrementMfaFailAttempts(userId);
                loginLogService.updateMfaLog(userId, LoginLog.Status.FAILED, method);
            } else {
                // OTP_EXPIRED
                loginLogService.updateMfaLog(userId, LoginLog.Status.FAILED, method);
            }
            throw ex;
        }

        // ✅ XÁC THỰC MFA THÀNH CÔNG
        log.info("MFA verified successfully. User ID: {}", userId);
        // TẮT CẢNH BÁO ĐỎ Ở FRONTEND
        // =======================================================
        loginLogService.resolveRecentAnomaly(userId);
        // loginLogService.updateMfaLog(userId, LoginLog.Status.SUCCESS, method);

        // 🔥 Cập nhật trusted device (đánh dấu mốc thời gian thiết bị này là tin cậy)
        loginLogService.refreshTrustedDevice(
                userId,
                request.getDeviceFingerprint());

        loginLogService.processAndSaveLog(
                userId,
                request.getDeviceFingerprint(),
                LoginLog.Status.SUCCESS,
                httpServletRequest);

        // =======================================================
        // 👉 BƯỚC MỚI BẮT BUỘC: KHAI SINH SESSION CHO MÁY LẠ
        // =======================================================
        String ipAddress = HttpRequestUtils.getClientIp(httpServletRequest);
        String userAgent = httpServletRequest.getHeader("User-Agent");
        String deviceName = DeviceUtils.getDeviceName(httpServletRequest);
        String location = "Chưa xác định";
        String sessionId = java.util.UUID.randomUUID().toString();

        // (Lưu ý: Đảm bảo bạn đã inject userSessionService vào Controller/Service này)
        userSessionService.createSession(
                user.getId(),
                sessionId,
                request.getDeviceFingerprint(),
                deviceName,
                ipAddress,
                location,
                userAgent);

        // 🔐 Cấp token (Truyền thêm sessionId vào Access Token)
        String accessToken = tokenProvider.generateAccessToken(user, sessionId);

        // (Tùy thuộc vào thiết kế RefreshToken của bạn có cần sessionId không, nếu có
        // thì thêm vào tương tự)
        String refreshToken = tokenProvider.generateRefreshToken(user);

        return LoginResponse.builder()
                .accessToken(accessToken)
                .refreshToken(refreshToken)
                .userId(user.getId())
                .username(user.getUsername())
                .email(user.getEmail())
                .fullName(user.getFullName())
                .role(user.getRole())
                .mfaEnabled(user.isMfaEnabled())
                .build();
    }

    // @Transactional
    // public LoginResponse verifyLoginOtp(VerifyLoginRequest request) {
    // // 1. Giải mã và kiểm tra sessionToken (Dùng hàm bạn đã viết)
    // // Nếu token hết hạn hoặc sai loại (không phải MFA_SESSION), nó sẽ tự throw
    // // Exception ở đây
    // Long userId = tokenProvider.getUserIdFromToken(request.getSessionToken(),
    // "MFA_SESSION");

    // // 2. Lấy User từ DB
    // User user = userRepository.findById(userId)
    // .orElseThrow(() -> new ResourceNotFoundException("User not found"));

    // // 3. Kiểm tra OTP (App hay Email tùy trạng thái mfaEnabled)
    // boolean isValid;
    // if (user.isMfaEnabled()) {
    // // Gọi hàm kiểm tra Google Authenticator (TOTP)
    // isValid = mfaService.verifyTotpLogin(user.getId(), request.getOtpCode());
    // } else {
    // // Gọi hàm kiểm tra Email OTP
    // isValid = mfaService.verifyOtp(user.getId(), request.getOtpCode());
    // }

    // if (!isValid) {
    // throw new BadCredentialsException("Mã xác thực không chính xác hoặc đã hết
    // hạn");
    // }

    // // 4. CẬP NHẬT THIẾT BỊ TIN CẬY (Ân hạn 5 ngày)
    // loginLogService.refreshTrustedDevice(user.getId(),
    // request.getDeviceFingerprint());

    // // 5. Cấp bộ Token chính thức để vào Dashboard
    // String accessToken = tokenProvider.generateAccessToken(user);
    // String refreshToken = tokenProvider.generateRefreshToken(user);

    // return LoginResponse.builder()
    // .accessToken(accessToken)
    // // .refreshToken(refreshToken) // Trả thêm refresh token cho chuyên nghiệp
    // .userId(user.getId())
    // .username(user.getUsername())
    // .role(user.getRole())
    // .build();
    // }

    // @Transactional(noRollbackFor = RuntimeException.class)
    // public MfaVerifyResponse verifyMfa(MfaVerifyRequest request,
    // HttpServletRequest httpServletRequest) {

    // log.info("MFA verification attempt");

    // Long userId = tokenProvider.getUserIdFromToken(request.getSessionToken(),
    // "MFA_SESSION");
    // User user = userRepository.findById(userId)
    // .orElseThrow(() -> new ResourceNotFoundException("User not found"));

    // try {
    // // Gọi hàm kiểm tra. Nếu chạy qua được dòng này nghĩa là OTP ĐÚNG 100%.
    // mfaService.verifyOtp(userId, request.getMfaCode());

    // } catch (OtpException ex) {
    // String errorCode = ex.getCode(); // 👉 Đổi thành getCode() cho khớp với class
    // của bạn

    // if ("OTP_INVALID".equals(errorCode)) {
    // loginLogService.incrementMfaFailAttempts(userId);
    // } else if ("OTP_LOCKED".equals(errorCode)) {
    // // Nhập sai lần 3: Vừa cộng dồn cho đủ 3, vừa chốt sổ FAILED
    // loginLogService.incrementMfaFailAttempts(userId);
    // loginLogService.updateMfaLog(userId, LoginLog.Status.FAILED,
    // LoginLog.MfaMethod.EMAIL);

    // } else {
    // // OTP_EXPIRED (Hết hạn): Không cộng dồn, chỉ chốt FAILED
    // loginLogService.updateMfaLog(userId, LoginLog.Status.FAILED,
    // LoginLog.MfaMethod.EMAIL);
    // }

    /**
     * Verify OTP when user failed login 5 times.
     * This resets the fail count and allows login.
     * 
     * @param request            VerifyLoginRequest containing
     *                           mfaVerificationSessionToken and OTP
     * @param httpServletRequest for logging
     * @return LoginResponse with accessToken and refreshToken
     */
    @Transactional
    public LoginResponse verifyFailedAttemptsOtp(VerifyLoginRequest request, HttpServletRequest httpServletRequest) {

        log.info("🔐 VERIFYING OTP FOR FAILED LOGIN ATTEMPTS");
        log.info("sessionToken={}, otpCode={}", request.getSessionToken(), request.getOtpCode());

        // 1. Extract userId from mfaVerificationSessionToken
        Long userId = tokenProvider.getUserIdFromToken(
                request.getSessionToken(), "MFA_SESSION");

        log.info("✅ Extracted userId={} from session token", userId);

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found"));

        log.info("✅ Found user: {}, current failCount={}", user.getUsername(), user.getFailCount());

        try {
            // 2. Verify OTP
            log.info("🔍 About to call mfaService.verifyOtp()");
            mfaService.verifyOtp(userId, request.getOtpCode());
            log.info("✅ mfaService.verifyOtp() passed");

        } catch (OtpException ex) {
            log.warn("❌ OTP VERIFICATION FAILED: code={}, message={}", ex.getCode(), ex.getMessage());
            throw ex;
        }

        // 3. ✅ OTP verified successfully - Reset fail count
        user.setFailCount(0);
        userRepository.save(user);

        log.info("OTP verified successfully. Reset fail count for user: {}", userId);

        // 4. Create session and generate tokens
        String sessionId = UUID.randomUUID().toString();
        String ipAddress = HttpRequestUtils.getClientIp(httpServletRequest);
        String userAgent = httpServletRequest.getHeader("User-Agent");
        String deviceName = DeviceUtils.getDeviceName(httpServletRequest);
        String location = "Chưa xác định";

        userSessionService.createSession(
                user.getId(),
                sessionId,
                request.getDeviceFingerprint(),
                deviceName,
                ipAddress,
                location,
                userAgent);

        // 5. Generate access and refresh tokens
        String accessToken = tokenProvider.generateAccessToken(user, sessionId);
        String refreshToken = tokenProvider.generateRefreshToken(user);

        // 6. Log success
        loginLogService.processAndSaveLog(
                userId,
                request.getDeviceFingerprint(),
                LoginLog.Status.SUCCESS,
                httpServletRequest);

        return LoginResponse.builder()
                .userId(user.getId())
                .username(user.getUsername())
                .email(user.getEmail())
                .fullName(user.getFullName())
                .role(user.getRole())
                .mfaEnabled(user.isMfaEnabled())
                .accessToken(accessToken)
                .refreshToken(refreshToken)
                .build();
    }
}
// throw ex;
// }

// log.info("MFA verified successfully. User ID: {}", userId);

// String accessToken = tokenProvider.generateAccessToken(user);
// String refreshToken = tokenProvider.generateRefreshToken(user);

// // 👉 KỊCH BẢN THÀNH CÔNG: Chốt sổ log từ MFA_CHALLENGE thành SUCCESS
// loginLogService.updateMfaLog(userId, LoginLog.Status.SUCCESS,
// LoginLog.MfaMethod.EMAIL);

// MfaVerifyResponse.UserInfo userInfo = new MfaVerifyResponse.UserInfo(
// user.getId(),
// user.getUsername(),
// user.getEmail(),
// user.getFullName());

// return MfaVerifyResponse.builder()
// .accessToken(accessToken)
// .refreshToken(refreshToken)
// .expiresIn(3600000)
// .tokenType("Bearer")
// .user(userInfo)
// .build();
// }
// ================= LOG HELPER =================

// private void saveLog(Long userId,
// LoginLog.Status status,
// HttpServletRequest request) {
// LoginLog log = new LoginLog();
// log.setUserId(userId);
// log.setLoginTime(LocalDateTime.now());

// // Lấy IP thật của người dùng nếu đứng sau Proxy/Load Balancer

// String ipAddress = request.getHeader("X-Forwarded-For");
// if (ipAddress == null || ipAddress.isEmpty() ||
// "unknown".equalsIgnoreCase(ipAddress)) {

// ipAddress = request.getRemoteAddr();

// } else {

// ipAddress = ipAddress.split(",")[0].trim();

// }

// log.setIpAddress(ipAddress);

// log.setUserAgent(request.getHeader("User-Agent"));

// log.setStatus(status);

// // Xử lý logic đếm số lần sai và khóa tài khoản

// int currentFailCount = 0;

// if (userId != null) {

// User user = userRepository.findById(userId).orElse(null);

// if (user != null) {

// if (status == LoginLog.Status.FAILED) {

// user.setFailCount(user.getFailCount() + 1);

// if (user.getFailCount() >= 5) { // Khóa tài khoản nếu sai 5 lần liên tiếp

// user.setLocked(true);

// user.setLockedReason("Tài khoản bị khóa do quá 5 lần đăng nhập thất bại");

// }

// } else if (status == LoginLog.Status.SUCCESS) {

// user.setFailCount(0); // Đăng nhập thành công -> Reset đếm số lần sai

// user.setLastLoginAt(LocalDateTime.now()); // Cập nhật thời gian online cuối

// }

// userRepository.save(user);

// currentFailCount = user.getFailCount();

// }

// }

// log.setFailAttempts(currentFailCount);

// log.setIsAnomaly(false);

// loginLogService.save(log);

// }

// @Transactional
// public LoginResponse login(LoginRequest loginRequest, HttpServletRequest
// httpServletRequest)) {
// log.info("User login attempt with username or email: {}",
// request.getUsernameOrEmail());

// // 1. Tìm user bằng username hoặc email
// User user = userRepository.findByUsername(request.getUsernameOrEmail())
// .orElseGet(() -> userRepository.findByEmail(request.getUsernameOrEmail())
// .orElseThrow(() -> new IllegalArgumentException("Username or email not
// found")));

// // 2. Kiểm tra password
// if (!PasswordEncoder.matches(request.getPassword(), user.getPasswordHash()))
// {
// throw new IllegalArgumentException("Invalid password");
// }

// // 3. Kiểm tra trạng thái account
// if (!user.isActive()) {
// throw new IllegalArgumentException("Account is not activated. Please verify
// your email first");
// }
// if (user.isLocked()) {
// throw new IllegalArgumentException("Account is locked. Reason: " +
// user.getLockedReason());
// }

// log.info("User credentials verified successfully. User ID: {}",
// user.getId());

// // 4. Khởi tạo builder chung cho response
// LoginResponse.LoginResponseBuilder responseBuilder = LoginResponse.builder()
// .userId(user.getId())
// .username(user.getUsername())
// .email(user.getEmail())
// .fullName(user.getFullName())
// .role(user.getRole())
// .mfaEnabled(user.isMfaEnabled());

// // 5. Xử lý phân nhánh Token dựa trên cấu hình MFA
// if (user.isMfaEnabled()) {
// // 🔥 Tạo OTP và gửi cho user
// String otp = mfaService.generateOtp(user.getId());
// emailService.sendOtp(user.getEmail(), otp);
// log.info("OTP generated and sent to email: {}", user.getEmail());

// // Cấp Session Token (ví dụ: hiệu lực 5 phút)
// String sessionToken = tokenProvider.generateMfaSessionToken(user);
// responseBuilder.sessionToken(sessionToken);
// log.info("MFA is enabled. Issued sessionToken for User ID: {}",
// user.getId());
// } else {
// // Cấp Access Token (đăng nhập thành công hoàn toàn)
// String accessToken = tokenProvider.generateAccessToken(user);
// responseBuilder.accessToken(accessToken);
// log.info("User logged in fully. Issued accessToken for User ID: {}",
// user.getId());
// }

// return responseBuilder.build();
// }

// @Transactional
// public MfaVerifyResponse verifyMfa(MfaVerifyRequest request) {
// log.info("MFA verification attempt");

// // 1. Lấy userId từ sessionToken
// Long userId = tokenProvider.getUserIdFromToken(request.getSessionToken(),
// "MFA_SESSION");

// // 2. Tìm user
// User user = userRepository.findById(userId)
// .orElseThrow(() -> new IllegalArgumentException("User not found"));

// // 3. Verify MFA code (OTP hoặc TOTP)
// boolean validMfa = mfaService.verifyOtp(userId, request.getMfaCode());
// if (!validMfa) {
// throw new IllegalArgumentException("Invalid or expired MFA code");
// }

// log.info("MFA verified successfully. User ID: {}", userId);

// // 4. Tạo Access Token + Refresh Token
// String accessToken = tokenProvider.generateAccessToken(user);
// String refreshToken = tokenProvider.generateRefreshToken(user);

// // 5. Build response
// MfaVerifyResponse.UserInfo userInfo = new MfaVerifyResponse.UserInfo(
// user.getId(),
// user.getUsername(),
// user.getEmail(),
// user.getFullName());

// return MfaVerifyResponse.builder()
// .accessToken(accessToken)
// .refreshToken(refreshToken)
// .expiresIn(3600000) // 1 giờ
// .tokenType("Bearer")
// .user(userInfo)
// .build();
// }
// }
// @Transactional(noRollbackFor = IllegalArgumentException.class)
// public MfaVerifyResponse verifyMfa(MfaVerifyRequest request,
// HttpServletRequest httpServletRequest) {

// log.info("MFA verification attempt");

// Long userId = tokenProvider.getUserIdFromToken(
// request.getSessionToken(),
// "MFA_SESSION");

// User user = userRepository.findById(userId)
// .orElseThrow(() -> new IllegalArgumentException("User not found"));

// boolean validMfa = mfaService.verifyOtp(userId, request.getMfaCode());

// if (!validMfa) {

// saveLog(userId, LoginLog.Status.FAILED, httpServletRequest);

// throw new IllegalArgumentException("Invalid or expired MFA code");
// }

// log.info("MFA verified successfully. User ID: {}", userId);

// String accessToken = tokenProvider.generateAccessToken(user);
// String refreshToken = tokenProvider.generateRefreshToken(user);

// // ✅ LOGIN SUCCESS (sau khi MFA)
// saveLog(userId, LoginLog.Status.SUCCESS, httpServletRequest);

// MfaVerifyResponse.UserInfo userInfo = new MfaVerifyResponse.UserInfo(
// user.getId(),
// user.getUsername(),
// user.getEmail(),
// user.getFullName());

// return MfaVerifyResponse.builder()
// .accessToken(accessToken)
// .refreshToken(refreshToken)
// .expiresIn(3600000)
// .tokenType("Bearer")
// .user(userInfo)
// .build();
// }
