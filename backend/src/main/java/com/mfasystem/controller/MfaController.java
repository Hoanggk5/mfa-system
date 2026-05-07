package com.mfasystem.controller;

import com.mfasystem.dto.ApiResponse;
import com.mfasystem.dto.MfaStatusResponse;
import com.mfasystem.model.User;
import com.mfasystem.service.MfaService;

import lombok.RequiredArgsConstructor;

import org.springframework.boot.autoconfigure.neo4j.Neo4jProperties.Authentication;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@RestController
@RequestMapping("/api/mfa")
@RequiredArgsConstructor
public class MfaController {

    private final MfaService mfaService;

    @GetMapping("/status")
    public ResponseEntity<?> getMfaStatus() {
        try {
            // 1. Lấy userId từ Token
            Long userId = (Long) SecurityContextHolder.getContext().getAuthentication().getPrincipal();

            // 2. Gọi Service để lấy trạng thái
            boolean isEnabled = mfaService.isMfaEnabled(userId);

            // 3. Sử dụng DTO bạn vừa tạo thay vì dùng Map
            MfaStatusResponse responseData = new MfaStatusResponse(isEnabled);

            // Trả về JSON: { "success": true, "message": "...", "data": { "enabled": true }
            // }
            return ResponseEntity.ok(ApiResponse.success("Lấy trạng thái MFA thành công", responseData));

        } catch (Exception e) {
            return ResponseEntity.status(401).body(ApiResponse.error("Vui lòng đăng nhập lại"));
        }
    }

    /**
     * API: POST /api/mfa/disable
     * Chức năng: Tắt xác thực 2 bước
     */
    @PostMapping("/disable")
    public ResponseEntity<?> disableMfa() {
        try {
            Long userId = (Long) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
            mfaService.disableMfa(userId);
            return ResponseEntity.ok(ApiResponse.success("Đã tắt xác thực 2 bước", null));
        } catch (Exception e) {
            return ResponseEntity.status(400).body(ApiResponse.error("Không thể tắt MFA lúc này"));
        }
    }

    // =========================
    // GET SETUP QR
    // =========================
    @GetMapping("/setup")
    public ResponseEntity<?> setupMfa() throws Exception {

        Long userId = getCurrentUserId();

        User user = mfaService.getUserById(userId);

        Map<String, String> data = mfaService.generateSetupData(user);

        return ResponseEntity.ok(
                ApiResponse.success("Lấy QR thành công", data));
    }

    // =========================
    // VERIFY SETUP
    // =========================
    @PostMapping("/verify-setup")
    public ResponseEntity<?> verifySetup(@RequestBody Map<String, String> request) {

        Long userId = getCurrentUserId();
        String otpCode = request.get("otpCode");

        boolean result = mfaService.verifyAndEnableMfa(userId, otpCode);

        if (result) {
            return ResponseEntity.ok(
                    ApiResponse.success("Bật MFA thành công!", null));
        }

        return ResponseEntity
                .badRequest()
                .body(ApiResponse.error("Mã OTP không chính xác hoặc đã hết hạn"));
    }

    // =========================
    // HELPER: lấy userId an toàn
    // =========================
    private Long getCurrentUserId() {
        return (Long) SecurityContextHolder
                .getContext()
                .getAuthentication()
                .getPrincipal();
    }
}

// @RestController
// @RequestMapping("/api/mfa")
// @RequiredArgsConstructor
// public class MfaController {

// private final UserRepository userRepository;

// // Bộ nhớ tạm để giữ Secret trong lúc chờ Verify (Key: userId, Value: secret)
// // Trong thực tế hãy dùng Redis: redisTemplate.opsForValue().set(userId,
// secret,
// // 5, TimeUnit.MINUTES);
// private static final Map<Long, String> tempSecretStorage = new
// ConcurrentHashMap<>();

// @GetMapping("/setup")
// public ResponseEntity<?> setupMfa() throws Exception {
// Long userId = (Long)
// SecurityContextHolder.getContext().getAuthentication().getPrincipal();
// User user = userRepository.findById(userId).orElseThrow();

// // 1. Tạo secret mới
// String secret = new DefaultSecretGenerator().generate();

// // 2. LƯU VÀO BỘ NHỚ TẠM TRÊN SERVER (Không lưu vào DB, không để Frontend
// quyết
// // định)
// tempSecretStorage.put(userId, secret);

// // 3. Tạo QR Data
// QrData data = new QrData.Builder()
// .label(user.getEmail())
// .secret(secret)
// .issuer("MySystem-" + user.getEmail()) // Ép nhãn dán phải chứa email
// .build();
// System.out.println(user.getEmail());
// String qrImageBase64 = Utils.getDataUriForImage(
// new ZxingPngQrGenerator().generate(data),
// new ZxingPngQrGenerator().getImageMimeType());

// // Trả về secret chỉ để Frontend HIỂN THỊ (nhập tay), không dùng để Verify
// return ResponseEntity.ok(ApiResponse.success("Lấy QR thành công",
// Map.of("qrCode", qrImageBase64, "secret", secret)));
// }

// @PostMapping("/verify-setup")
// public ResponseEntity<?> verifySetup(@RequestBody Map<String, String>
// request) {
// Long userId = (Long)
// SecurityContextHolder.getContext().getAuthentication().getPrincipal();
// String otpCode = request.get("otpCode");

// // 1. Lấy secret từ BỘ NHỚ TẠM trên Server
// String secret = tempSecretStorage.get(userId);
// if (secret == null) {
// return ResponseEntity.status(400).body(ApiResponse.error("Phiên thiết lập đã
// hết hạn hoặc chưa bắt đầu."));
// }

// // 2. Xác thực mã 6 số
// CodeVerifier verifier = new DefaultCodeVerifier(new DefaultCodeGenerator(),
// new SystemTimeProvider());
// if (verifier.isValidCode(secret, otpCode)) {

// // 3. XÁC THỰC ĐÚNG -> Mới chính thức lưu vào DB
// User user = userRepository.findById(userId).orElseThrow();
// user.setMfaSecret(secret);
// user.setMfaEnabled(true);
// userRepository.save(user);

// // 4. Xóa secret khỏi bộ nhớ tạm
// tempSecretStorage.remove(userId);

// return ResponseEntity.ok(ApiResponse.success("Bật MFA thành công!", null));
// }

// return ResponseEntity.status(400).body(ApiResponse.error("Mã OTP không chính
// xác."));
// }
// }