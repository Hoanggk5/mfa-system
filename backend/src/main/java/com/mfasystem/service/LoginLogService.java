package com.mfasystem.service;

import com.mfasystem.model.LoginLog;
import com.mfasystem.model.TrustedDevice;
import com.mfasystem.model.User;
import com.mfasystem.repository.LoginLogRepository;
import com.mfasystem.repository.TrustedDeviceRepository;
import com.mfasystem.repository.UserRepository;
import jakarta.servlet.http.HttpServletRequest;
import lombok.Getter;
import lombok.RequiredArgsConstructor;
import lombok.Setter;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.client.RestTemplate;

import com.mfasystem.util.DeviceUtils;
import com.mfasystem.util.HttpRequestUtils;
import ua_parser.Client;
import ua_parser.Parser;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Slf4j
public class LoginLogService {

    private final LoginLogRepository loginLogRepository;
    private final UserRepository userRepository;
    private final RestTemplate restTemplate;
    private final TrustedDeviceRepository trustedDeviceRepository;
    private final RiskAssessmentService riskAssessmentService;

    public boolean isMfaBypassValid(Long userId, String fingerprint) {
        return trustedDeviceRepository.findByUserIdAndDeviceFingerprint(userId, fingerprint)
                .map(device -> {
                    LocalDateTime expirationTime = device.getLastMfaVerifiedAt().plusDays(5);
                    return LocalDateTime.now().isBefore(expirationTime);
                })
                .orElse(false);
    }

    // Cập nhật hoặc thêm mới thiết bị vào danh sách tin cậy sau khi OTP đúng
    @Transactional
    public void refreshTrustedDevice(Long userId, String fingerprint) {
        TrustedDevice device = trustedDeviceRepository
                .findByUserIdAndDeviceFingerprint(userId, fingerprint)
                .orElse(new TrustedDevice());

        device.setUserId(userId);
        device.setDeviceFingerprint(fingerprint);
        device.setLastMfaVerifiedAt(LocalDateTime.now());

        trustedDeviceRepository.save(device);
    }

    // 1. Hàm mồi đồng bộ
    public void processAndSaveLog(Long userId, String deviceFingerprint, LoginLog.Status status,
            HttpServletRequest request) {
        String ip = HttpRequestUtils.getClientIp(request);
        String userAgent = request.getHeader("User-Agent");
        String secChUa = request.getHeader("Sec-CH-UA");

        // In ra console để xem thực tế trình duyệt gửi cái gì lên
        System.out.println("====== DEBUG BROWSER ======");
        System.out.println("User-Agent: " + userAgent);
        System.out.println("Sec-CH-UA: " + secChUa);
        System.out.println("===========================");

        saveLogAsync(userId, deviceFingerprint, status, ip, userAgent, secChUa);
    }

    // 2. Hàm xử lý ngầm
    // Thêm String secChUa vào tham số
    @Async("logTaskExecutor")
    protected void saveLogAsync(Long userId, String deviceFingerprint, LoginLog.Status status, String ip,
            String userAgentStr, String secChUa) {
        try {
            LoginLog loginLog = new LoginLog();
            loginLog.setUserId(userId);
            loginLog.setLoginTime(LocalDateTime.now());
            loginLog.setStatus(status);
            loginLog.setIpAddress(ip);
            loginLog.setUserAgent(userAgentStr);

            // 👉 BƯỚC 1: Xử lý Device Fingerprint
            if (deviceFingerprint != null && !deviceFingerprint.trim().isEmpty()) {
                loginLog.setDeviceFingerprint(deviceFingerprint);
            } else {
                // Đảm bảo luôn có fingerprint để chấm điểm
                loginLog.setDeviceFingerprint(generateHash(userAgentStr));
            }

            // 👉 BƯỚC 2: Phân tích các thông tin khác (Truyền thêm secChUa)
            parseUserAgent(loginLog, userAgentStr, secChUa);
            enrichGeoInfo(loginLog, ip);

            // =========================================================
            // 👉 BƯỚC 3: CHẤM ĐIỂM RỦI RO (THÊM VÀO ĐÂY)
            // =========================================================
            // Lấy fingerprint chuẩn từ loginLog (đề phòng trường hợp fallback ở Bước 1)
            RiskAssessmentService.RiskResult risk = riskAssessmentService.evaluateRisk(userId,
                    loginLog.getDeviceFingerprint());
            System.out.println(
                    "Kiểm tra trước khi lưu - Điểm: " + risk.riskScore() + " | Bất thường: " + risk.isAnomaly());
            loginLog.setRiskScore(risk.riskScore());
            loginLog.setIsAnomaly(risk.isAnomaly());
            loginLog.setResolved(false); // Mặc định log mới là chưa giải quyết (hiện cảnh báo đỏ)

            // Ngoại lệ: Nếu tài khoản bị khóa cứng (BLOCKED) -> Ép rủi ro lên 1.0
            if (LoginLog.Status.BLOCKED.equals(status)) {
                loginLog.setRiskScore(1.0);
                loginLog.setIsAnomaly(true);
            }
            // =========================================================

            // 👉 BƯỚC 4: Lưu xuống Database
            saveToDatabase(userId, status, loginLog);

        } catch (Exception e) {
            log.error("Lỗi khi xử lý log bất đồng bộ cho user {}: {}", userId, e.getMessage());
        }
    }

    /**
     * Hàm dự phòng: Tạo mã băm (Hash) từ chuỗi User-Agent
     * nếu Frontend không gửi mã thiết bị lên.
     */
    private String generateHash(String input) {
        if (input == null || input.trim().isEmpty()) {
            return "unknown-device";
        }
        // Dùng thuật toán băm nội tại của Java để tạo ra chuỗi hex 8 ký tự (ví dụ:
        // c839c588)
        return Integer.toHexString(input.hashCode());
    }

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void saveToDatabase(Long userId, LoginLog.Status status, LoginLog loginLog) {
        System.out.println(">>> DEBUG: Status truyền vào hàm là: [" + status + "]");
        // =========================================
        // 1. KIỂM TRA ĐIỀU KIỆN TIÊN QUYẾT (CHẶN RÁC)
        // =========================================
        if (userId == null) {
            // log.warn("Ngăn chặn ghi log: Tài khoản đăng nhập không tồn tại (userId là
            // null).");
            return; // Thoát hàm ngay lập tức, hủy bỏ việc ghi log
        }

        User user = userRepository.findById(userId).orElse(null);
        if (user == null) {
            // log.warn("Ngăn chặn ghi log: Không tìm thấy tài khoản với ID = {} trong
            // Database.", userId);
            return; // Thoát hàm ngay lập tức
        }

        // =========================================
        // 2. CẬP NHẬT TRẠNG THÁI TÀI KHOẢN
        // =========================================
        int failCountBeforeThisAttempt = 0;

        if (status == LoginLog.Status.FAILED) {
            failCountBeforeThisAttempt = user.getFailCount();
            user.setFailCount(failCountBeforeThisAttempt + 1);
        } else if (status == LoginLog.Status.SUCCESS) {
            user.setFailCount(0);
            user.setLastLoginAt(LocalDateTime.now());
        } else if (status == LoginLog.Status.MFA_CHALLENGE) {
            user.setFailCount(0);
        }

        userRepository.save(user); // Lưu cập nhật của bảng User

        // =========================================
        // 3. GHI LOG ĐĂNG NHẬP (Chỉ chạy đến đây khi User hợp lệ)
        // =========================================
        loginLog.setFailAttempts(failCountBeforeThisAttempt);
        // NẾU LÀ SUCCESS THÌ MỚI ÉP VỀ FALSE, CÒN LẠI (MFA_CHALLENGE) THÌ GIỮ NGUYÊN
        // KẾT QUẢ CHẤM ĐIỂM
        if (LoginLog.Status.SUCCESS.equals(status)) {
            System.out.println(">>> ĐÃ NHẬN DIỆN SUCCESS - ĐANG RESET ĐIỂM");
            loginLog.setIsAnomaly(false);
            loginLog.setRiskScore(0.0);
        }

        System.out.println(">>> GIÁ TRỊ THỰC TẾ LƯU DB: " + loginLog.getIsAnomaly()); // Dòng 2

        loginLogRepository.save(loginLog); // Lưu xuống bảng login_logs an toàn
    }

    /**
     * Đếm số lần đăng nhập sai trong 30 phút qua
     */
    public int countRecentFailures(Long userId) {
        LocalDateTime thirtyMinsAgo = LocalDateTime.now().minusMinutes(30);
        return loginLogRepository.countByUserIdAndStatusAndLoginTimeAfter(
                userId, LoginLog.Status.FAILED, thirtyMinsAgo);
    }

    /**
     * Kiểm tra IP này đã từng đăng nhập thành công trước đây chưa
     */
    public boolean isKnownIp(Long userId, String ipAddress) {
        return loginLogRepository.existsByUserIdAndIpAddressAndStatus(
                userId, ipAddress, LoginLog.Status.SUCCESS);
    }

    /**
     * Lưu Log kèm theo điểm rủi ro từ AI
     */
    @Transactional
    public void saveLogWithAiResult(Long userId, String fingerprint, LoginLog.Status status,
            int riskScore, boolean isAnomaly, String reasons,
            HttpServletRequest request) {
        LoginLog log = LoginLog.builder()
                .userId(userId)
                .deviceFingerprint(fingerprint)
                .ipAddress(HttpRequestUtils.getClientIp(request))
                .userAgent(request.getHeader("User-Agent"))
                .browser(DeviceUtils.getBrowser(request))
                .os(DeviceUtils.getOs(request))
                .deviceType(DeviceUtils.getDeviceType(request))
                .loginTime(LocalDateTime.now())
                .status(status)
                .riskScore((double) riskScore)
                .isAnomaly(isAnomaly)
                .isResolved(false)
                .failureReason(reasons)
                .build();

        // log.info("💾 SAVING LOGIN LOG: userId={}, status={}, isAnomaly={},
        // reasons={}",
        // userId, status, isAnomaly, reasons);

        loginLogRepository.save(log);

        // log.info("✅ LOG SAVED TO DATABASE");
    }

    private void parseUserAgent(LoginLog loginLog, String userAgentStr, String secChUa) {
        if (userAgentStr == null || userAgentStr.isBlank()) {
            loginLog.setBrowser("Unknown");
            loginLog.setOs("Unknown");
            loginLog.setDeviceType("Unknown");
            return;
        }

        // 1. ƯU TIÊN 1: Phân tích chính xác trình duyệt từ Sec-CH-UA (Nếu có)
        if (secChUa != null && !secChUa.isBlank()) {
            if (secChUa.contains("Microsoft Edge") || secChUa.contains("Edg")) {
                loginLog.setBrowser("Microsoft Edge");
            } else if (secChUa.contains("Brave")) {
                loginLog.setBrowser("Brave");
            } else if (secChUa.contains("Opera") || secChUa.contains("OPR")) {
                loginLog.setBrowser("Opera");
            } else if (secChUa.contains("Google Chrome") || secChUa.contains("Chrome")) {
                loginLog.setBrowser("Google Chrome");
            }
        }

        // 2. ƯU TIÊN 2: Dùng thư viện Parser để lấy Hệ điều hành (OS) và Loại thiết bị
        // (Device)
        try {
            Parser uaParser = new Parser();
            Client c = uaParser.parse(userAgentStr);

            // Chỉ dùng Parser để lấy tên Browser nếu bước 1 không lấy được (trình duyệt cũ
            // không hỗ trợ Sec-CH-UA)
            if (loginLog.getBrowser() == null) {
                String browserName = c.userAgent.family;
                String browserVer = c.userAgent.major != null ? c.userAgent.major : "";
                loginLog.setBrowser((browserName + " " + browserVer).trim());
            }

            loginLog.setOs(c.os.family);

            String deviceType = c.device.family;
            if ("Other".equals(deviceType)) {
                deviceType = "Computer";
            }
            loginLog.setDeviceType(deviceType);

        } catch (Exception e) {
            log.warn("Lỗi khi parse User-Agent: {}", e.getMessage());
            if (loginLog.getBrowser() == null) {
                loginLog.setBrowser("Unknown");
            }
            loginLog.setOs("Unknown");
            loginLog.setDeviceType("Unknown");
        }
    }

    private void enrichGeoInfo(LoginLog loginLog, String ip) {
        if (ip == null || ip.equals("0:0:0:0:0:0:0:1") || ip.equals("127.0.0.1")) {
            loginLog.setCountry("Local");
            loginLog.setCity("Local");
            return;
        }
        try {
            String url = "http://ip-api.com/json/" + ip + "?fields=country,city,lat,lon";
            GeoResponse geo = restTemplate.getForObject(url, GeoResponse.class);
            if (geo != null) {
                loginLog.setCountry(geo.getCountry());
                loginLog.setCity(geo.getCity());
            }
        } catch (Exception e) {
            log.warn("GeoIP lookup failed for IP {}: {}", ip, e.getMessage());
        }
    }

    /**
     * Tăng số lần nhập sai OTP (Giữ nguyên trạng thái MFA_CHALLENGE).
     * Dùng REQUIRES_NEW để đảm bảo lưu thành công vào DB dù sau đó có throw
     * Exception.
     */
    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void incrementMfaFailAttempts(Long userId) {

        // 1. Tìm chính xác dòng log đang chờ (MFA_CHALLENGE) mới nhất của user
        LoginLog lastLog = loginLogRepository.findFirstByUserIdAndStatusOrderByLoginTimeDesc(
                userId, LoginLog.Status.MFA_CHALLENGE);

        if (lastLog != null) {
            // 2. Lấy số lần sai hiện tại cộng thêm 1
            int currentFails = lastLog.getFailAttempts() == null ? 0 : lastLog.getFailAttempts();
            lastLog.setFailAttempts(currentFails + 1);

            // 3. Lưu lại xuống Database
            loginLogRepository.save(lastLog);
        }
    }

    public boolean isTrustedDevice(Long userId, String deviceFingerprint) {
        if (deviceFingerprint == null || deviceFingerprint.trim().isEmpty()) {
            return false;
        }

        return trustedDeviceRepository
                .existsByUserIdAndDeviceFingerprint(userId, deviceFingerprint);
    }

    // * Đánh dấu cảnh báo đăng nhập bất thường gần nhất của người dùng là đã được
    // xử lý.
    @Transactional
    public void resolveRecentAnomaly(Long userId) {
        // Tìm cái log có cờ đỏ gần nhất
        Optional<LoginLog> anomalyLog = loginLogRepository
                .findFirstByUserIdAndIsAnomalyTrueAndIsResolvedFalseOrderByLoginTimeDesc(userId);

        // Nếu tìm thấy, đánh dấu là Đã giải quyết (isResolved = true)
        if (anomalyLog.isPresent()) {
            LoginLog log = anomalyLog.get();
            log.setResolved(true); // Tắt cảnh báo
            loginLogRepository.save(log);
        }
    }

    public List<LoginLog> getUnresolvedAlerts(Long userId) {
        return loginLogRepository.findByUserIdAndIsAnomalyTrueAndIsResolvedFalseOrderByLoginTimeDesc(userId);
    }

    public void resolveSingleAlert(Long logId, Long userId) {
        loginLogRepository.resolveAlertById(logId, userId);
    }

    public void resolveAllAlerts(Long userId) {
        loginLogRepository.resolveAllAlertsByUserId(userId);
    }

    @Getter
    @Setter
    static class GeoResponse {
        private String country;
        private String city;
        private Double lat;
        private Double lon;
    }

    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void updateMfaLog(Long userId, LoginLog.Status newStatus, LoginLog.MfaMethod mfaMethod) {
        LoginLog lastLog = loginLogRepository.findFirstByUserIdOrderByLoginTimeDesc(userId);
        if (lastLog != null && lastLog.getStatus() == LoginLog.Status.MFA_CHALLENGE) {
            lastLog.setStatus(newStatus);
            if (mfaMethod != null)
                lastLog.setMfaMethod(mfaMethod);
            if (newStatus == LoginLog.Status.SUCCESS) {
                userRepository.findById(userId).ifPresent(user -> {
                    user.setLastLoginAt(LocalDateTime.now());
                    userRepository.save(user);
                });
            }
            loginLogRepository.save(lastLog);
        }
    }
}

// @Service
// @RequiredArgsConstructor
// @Slf4j
// public class LoginLogService {

// private final LoginLogRepository loginLogRepository;
// private final UserRepository userRepository;

// @Transactional(propagation = Propagation.REQUIRES_NEW)
// public void saveLog(Long userId, LoginLog.Status status, HttpServletRequest
// request) {

// // --- Build log ---
// LoginLog loginLog = new LoginLog();
// loginLog.setUserId(userId);
// loginLog.setLoginTime(LocalDateTime.now());
// loginLog.setStatus(status);
// loginLog.setUserAgent(request.getHeader("User-Agent"));
// loginLog.setIpAddress(extractIp(request));
// loginLog.setIsAnomaly(false);

// // --- Cập nhật failCount trên User ---
// int failCountBeforeThisAttempt = 0;

// if (userId != null) {
// User user = userRepository.findById(userId).orElse(null);
// if (user != null) {

// if (status == LoginLog.Status.FAILED) {
// failCountBeforeThisAttempt = user.getFailCount(); // ✅ lấy TRƯỚC khi cộng
// user.setFailCount(failCountBeforeThisAttempt + 1);

// if (user.getFailCount() >= 5) {
// user.setLocked(true);
// user.setLockedReason("Khóa do sai mật khẩu quá 5 lần");
// log.warn("User {} bị khóa do sai mật khẩu quá 5 lần", userId);
// }

// } else if (status == LoginLog.Status.SUCCESS
// || status == LoginLog.Status.MFA_CHALLENGE) {
// user.setFailCount(0);
// if (status == LoginLog.Status.SUCCESS) {
// user.setLastLoginAt(LocalDateTime.now());
// }
// }

// userRepository.save(user);
// }
// }

// loginLog.setFailAttempts(failCountBeforeThisAttempt);
// loginLogRepository.save(loginLog);
// }

// @Transactional(propagation = Propagation.REQUIRES_NEW)
// public void updateMfaLog(Long userId, LoginLog.Status newStatus,
// LoginLog.MfaMethod mfaMethod) {

// LoginLog lastLog = loginLogRepository
// .findFirstByUserIdOrderByLoginTimeDesc(userId);

// if (lastLog != null && lastLog.getStatus() == LoginLog.Status.MFA_CHALLENGE)
// {
// lastLog.setStatus(newStatus);
// if (mfaMethod != null) {
// lastLog.setMfaMethod(mfaMethod);
// }
// if (newStatus == LoginLog.Status.SUCCESS) {
// // Cập nhật lastLoginAt khi MFA thành công
// userRepository.findById(userId).ifPresent(user -> {
// user.setLastLoginAt(LocalDateTime.now());
// userRepository.save(user);
// });
// }
// loginLogRepository.save(lastLog);
// }
// }

// private String extractIp(HttpServletRequest request) {
// String ip = request.getHeader("X-Forwarded-For");
// if (ip == null || ip.isBlank() || "unknown".equalsIgnoreCase(ip)) {
// return request.getRemoteAddr();
// }
// return ip.split(",")[0].trim();
// }
// }