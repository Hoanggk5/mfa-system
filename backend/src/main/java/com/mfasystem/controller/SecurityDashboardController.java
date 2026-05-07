package com.mfasystem.controller;

import com.mfasystem.dto.ApiResponse;
import com.mfasystem.dto.DeviceInfoDTO;
import com.mfasystem.dto.LoginHistoryDTO;
import com.mfasystem.model.LoginLog;
import com.mfasystem.security.jwt.JwtTokenProvider;
import com.mfasystem.service.LoginLogService;
import com.mfasystem.service.SecurityDashboardService;
import com.mfasystem.service.SseService;
import com.mfasystem.service.TrustedDeviceService;
import com.mfasystem.service.UserSessionService; // Đổi sang dùng UserSessionService

import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;

import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.security.Principal;
import java.util.List;

@RestController
@RequestMapping("/api/security/devices")
@RequiredArgsConstructor
public class SecurityDashboardController {

    // Tiêm UserSessionService thay vì TrustedDeviceService
    private final UserSessionService userSessionService;
    private final SseService sseService; // Dùng để bắn sự kiện đá văng
    private final TrustedDeviceService trustedDeviceService;

    @CrossOrigin(origins = "http://localhost:5173", allowCredentials = "true")
    @GetMapping(value = "/stream", produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    public SseEmitter stream(HttpServletRequest request) {
        String sessionId = (String) request.getAttribute("sessionId");
        return sseService.subscribe(sessionId);
    }

    /**
     * 1. Lấy danh sách tất cả thiết bị/phiên đang hoạt động
     */
    @GetMapping
    public ResponseEntity<ApiResponse<List<DeviceInfoDTO>>> getDevices(
            Principal principal,
            HttpServletRequest request) {

        Long userId = Long.parseLong(principal.getName());
        // Lấy sessionId hiện tại mà JwtFilter đã gắn vào request
        String currentSessionId = (String) request.getAttribute("sessionId");

        List<DeviceInfoDTO> devices = userSessionService.getActiveDevices(userId, currentSessionId);

        return ResponseEntity.ok(ApiResponse.success("Lấy danh sách thiết bị thành công", devices));
    }

    /**
     * 2. Đăng xuất/Thu hồi một thiết bị cụ thể theo sessionId
     */
    @DeleteMapping("/{sessionId}")
    public ResponseEntity<ApiResponse<Void>> revokeDevice(
            @PathVariable String sessionId,
            Principal principal,
            HttpServletRequest request) {

        Long userId = Long.parseLong(principal.getName());
        String currentSessionId = (String) request.getAttribute("sessionId");

        if (sessionId.equals(currentSessionId)) {
            return ResponseEntity.badRequest()
                    .body(ApiResponse.error("Không thể thu hồi phiên hiện tại. Vui lòng dùng chức năng Đăng xuất."));
        }

        // 👉 BƯỚC 1: Tìm xem cái Session này thuộc về máy có Fingerprint nào
        String fingerprint = userSessionService.getFingerprintBySessionId(sessionId);

        // 👉 BƯỚC 2: Xóa "Thẻ bài miễn tử" TOTP của máy đó trong bảng trusted_devices
        if (fingerprint != null) {
            // Bạn cần tiêm TrustedDeviceService vào Controller này nhé
            trustedDeviceService.removeTrustedDevice(userId, fingerprint);
        }

        // 👉 BƯỚC 3: Đá văng thiết bị ra ngoài (Xóa Session)
        userSessionService.revokeSession(userId, sessionId);

        return ResponseEntity
                .ok(ApiResponse.success("Đã thu hồi phiên và yêu cầu xác thực lại cho thiết bị này", null));
    }
    // @DeleteMapping("/{sessionId}")
    // public ResponseEntity<ApiResponse<Void>> revokeDevice(
    // @PathVariable String sessionId,
    // Principal principal,
    // HttpServletRequest request) {

    // Long userId = Long.parseLong(principal.getName());
    // String currentSessionId = (String) request.getAttribute("sessionId");

    // // Chặn không cho tự thu hồi phiên đang dùng (tránh lỗi UX)
    // if (sessionId.equals(currentSessionId)) {
    // return ResponseEntity.badRequest()
    // .body(ApiResponse.error("Không thể thu hồi phiên hiện tại. Vui lòng dùng chức
    // năng Đăng xuất."));
    // }

    // userSessionService.revokeSession(userId, sessionId);

    // return ResponseEntity.ok(ApiResponse.success("Đã đăng xuất thiết bị thành
    // công", null));
    // }

    /**
     * 3. Đăng xuất khỏi tất cả các thiết bị khác (trừ thiết bị đang cầm trên tay)
     */
    @PostMapping("/revoke-all")
    public ResponseEntity<ApiResponse<Void>> revokeAllDevices(
            Principal principal,
            HttpServletRequest request) {

        Long userId = Long.parseLong(principal.getName());
        String currentSessionId = (String) request.getAttribute("sessionId");

        // Không cần body truyền fingerprint nữa, truyền thẳng sessionId hiện hành xuống
        // Service
        userSessionService.revokeAllOtherSessions(userId, currentSessionId);

        return ResponseEntity.ok(ApiResponse.success("Đã đăng xuất khỏi tất cả thiết bị khác", null));
    }

    /**
     * 4. (Tùy chọn) API dùng khi người dùng chủ động bấm "Đăng xuất" trên thiết bị
     * hiện tại
     */
    @PostMapping("/logout")
    public ResponseEntity<ApiResponse<Void>> logoutCurrentDevice(
            Principal principal,
            HttpServletRequest request) {

        Long userId = Long.parseLong(principal.getName());
        String currentSessionId = (String) request.getAttribute("sessionId");

        userSessionService.revokeSession(userId, currentSessionId);

        return ResponseEntity.ok(ApiResponse.success("Đăng xuất thành công", null));
    }

    // @GetMapping("/login-history")
    // public ResponseEntity<ApiResponse<List<LoginHistoryDTO>>>
    // getLoginHistory(Principal principal) {
    // Long userId = Long.parseLong(principal.getName());
    // List<LoginHistoryDTO> history =
    // securityDashboardService.getLoginHistory(userId);
    // return ResponseEntity.ok(ApiResponse.success("Success", history));
    // }
}