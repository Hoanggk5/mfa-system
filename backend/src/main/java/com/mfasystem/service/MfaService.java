package com.mfasystem.service;

import java.util.Map;
import java.util.Optional;
import java.util.Random;
import java.util.concurrent.TimeUnit;

import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

import com.mfasystem.exception.OtpException;
import com.mfasystem.model.User;
import com.mfasystem.repository.UserRepository;
import com.mfasystem.storage.OtpStorage;
import com.mfasystem.storage.RedisOtpStorage;

import dev.samstevens.totp.code.CodeVerifier;
import dev.samstevens.totp.code.DefaultCodeGenerator;
import dev.samstevens.totp.code.DefaultCodeVerifier;
import dev.samstevens.totp.qr.QrData;
import dev.samstevens.totp.qr.QrGenerator;
import dev.samstevens.totp.qr.ZxingPngQrGenerator;
import dev.samstevens.totp.secret.DefaultSecretGenerator;
import dev.samstevens.totp.secret.SecretGenerator;
import dev.samstevens.totp.time.SystemTimeProvider;
import dev.samstevens.totp.util.Utils;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

@Service
@RequiredArgsConstructor
@Slf4j

public class MfaService {

    private final OtpStorage otpStorage;
    private final UserRepository userRepository;
    private final StringRedisTemplate redisTemplate;

    private final SecretGenerator secretGenerator = new DefaultSecretGenerator();
    private final QrGenerator qrGenerator = new ZxingPngQrGenerator();
    private final CodeVerifier codeVerifier = new DefaultCodeVerifier(new DefaultCodeGenerator(),
            new SystemTimeProvider());

    private static final String MFA_SETUP_PREFIX = "mfa:setup:";

    // =========================
    // 1. TẠO MFA SETUP (QR + SECRET TEMP)
    // =========================
    public Map<String, String> generateSetupData(User user) throws Exception {

        String secret = secretGenerator.generate();

        // Lưu Redis 5 phút (setup tạm thời)
        redisTemplate.opsForValue().set(
                MFA_SETUP_PREFIX + user.getId(),
                secret,
                5,
                TimeUnit.MINUTES);

        QrData qrData = new QrData.Builder()
                .label(user.getEmail())
                .secret(secret)
                .issuer("SecureSystem")
                .build();

        String qrImage = Utils.getDataUriForImage(
                qrGenerator.generate(qrData),
                qrGenerator.getImageMimeType());

        // ❌ KHÔNG trả secret ra frontend
        return Map.of(
                "qrCode", qrImage);
    }

    // =========================
    // 2. VERIFY OTP + ENABLE MFA
    // =========================
    public boolean verifyAndEnableMfa(Long userId, String otpCode) {

        String redisKey = MFA_SETUP_PREFIX + userId;
        String secret = redisTemplate.opsForValue().get(redisKey);

        if (secret == null) {
            log.warn("MFA setup expired or not found for user {}", userId);
            return false;
        }

        if (!codeVerifier.isValidCode(secret, otpCode)) {
            log.warn("Invalid MFA OTP for user {}", userId);
            return false;
        }

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        user.setMfaSecret(secret);
        user.setMfaEnabled(true);
        userRepository.save(user);

        // Xóa Redis sau khi thành công
        redisTemplate.delete(redisKey);

        log.info("MFA enabled successfully for user {}", userId);

        return true;
    }

    // ===============================
    // GENERATE OTP
    // ===============================
    public String generateOtp(Long userId) {

        RedisOtpStorage redis = (RedisOtpStorage) otpStorage;

        // 🔥 RATE LIMIT (60s)
        if (!redis.canRequestOtp(userId)) {
            long wait = redis.getRemainingCooldown(userId);
            log.warn("⏱️ OTP_RATE_LIMIT: user {} must wait {} seconds", userId, wait);
            throw new OtpException("OTP_RATE_LIMIT",
                    "Vui lòng đợi " + wait + " giây để yêu cầu OTP mới");
        }

        String otp = String.format("%06d", new Random().nextInt(999999));
        log.info("🎲 GENERATED OTP: userId={}, otp={}", userId, otp);

        otpStorage.saveOtp(userId, otp, 300); // TTL 5 phút
        log.info("💾 SAVED OTP TO REDIS: userId={}, otp={}, ttl=300s", userId, otp);

        return otp;
    }

    // ===============================
    // VERIFY OTP
    // ===============================
    public boolean verifyOtp(Long userId, String inputOtp) {

        log.info("🔍 VERIFYING OTP: userId={}, inputOtp={}", userId, inputOtp);

        Optional<String> storedOtp = otpStorage.getOtp(userId);

        // ❌ hết hạn
        if (storedOtp.isEmpty()) {
            log.warn("❌ OTP_EXPIRED: userId={}", userId);
            throw new OtpException("OTP_EXPIRED", "OTP đã hết hạn");
        }

        log.info("✅ OTP found in Redis: storedOtp={}, inputOtp={}", storedOtp.get(), inputOtp);

        // ❌ sai OTP
        if (!storedOtp.get().equals(inputOtp)) {
            log.warn("❌ OTP_INVALID: stored={}, input={}", storedOtp.get(), inputOtp);

            Long attempts = ((RedisOtpStorage) otpStorage).incrementFailAttempt(userId);
            log.info("📊 OTP fail attempt: {}/3", attempts);

            if (attempts >= 3) {
                otpStorage.deleteOtp(userId);
                log.warn("🔒 OTP_LOCKED: userId={} after 3 failed attempts", userId);
                throw new OtpException("OTP_LOCKED",
                        "Bạn đã nhập sai quá 3 lần. OTP đã bị hủy.");
            }

            throw new OtpException("OTP_INVALID",
                    "OTP không đúng. Bạn còn " + (3 - attempts) + " lần thử");
        }

        // ✅ đúng OTP
        log.info("✅✅ OTP VERIFIED SUCCESSFULLY for userId={}", userId);
        otpStorage.deleteOtp(userId);
        return true;
    }

    // ==========================================
    // 3. VERIFY TOTP FOR LOGIN (Authenticator App)
    // ==========================================
    public boolean verifyTotpLogin(Long userId, String otpCode) {
        // Lấy user từ DB để lấy Secret Key đã lưu
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        String secret = user.getMfaSecret();

        if (secret == null || !user.isMfaEnabled()) {
            log.warn("MFA is not enabled for user {}", userId);
            return false;
        }

        // Dùng codeVerifier (TOTP) để kiểm tra mã 6 số
        boolean isValid = codeVerifier.isValidCode(secret, otpCode);

        if (isValid) {
            log.info("TOTP verified successfully for user {}", userId);
        } else {
            log.warn("Invalid TOTP code for user {}", userId);
        }

        return isValid;
    }

    // ===============================
    // GET USER BY ID
    // ===============================
    public User getUserById(Long userId) {
        return userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
    }

    /**
     * Hàm kiểm tra trạng thái MFA của một người dùng
     */
    public boolean isMfaEnabled(Long userId) {
        // Service là nơi trực tiếp gọi Repository
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        return user.isMfaEnabled();
    }

    /**
     * Hàm tắt MFA và xóa chìa khóa cũ
     */
    public void disableMfa(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy người dùng"));

        user.setMfaEnabled(false);
        user.setMfaSecret(null); // Xóa sạch chìa khóa cũ cho an toàn
        userRepository.save(user);
    }
}
