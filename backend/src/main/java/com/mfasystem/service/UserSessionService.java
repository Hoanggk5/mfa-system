package com.mfasystem.service;

import com.mfasystem.dto.DeviceInfoDTO;
import com.mfasystem.model.TrustedDevice;
import com.mfasystem.model.UserSession;
import com.mfasystem.repository.TrustedDeviceRepository;
import com.mfasystem.repository.UserSessionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class UserSessionService {

    private final UserSessionRepository repository;
    private final TrustedDeviceRepository trustedDeviceRepository; // Inject thêm repo này
    private final StringRedisTemplate redisTemplate;
    private final SseService sseService; // Inject SseService để bắn sự kiện đá văng

    private static final String PREFIX = "session:";

    // 1. Thêm tham số location vào hàm tạo
    @Transactional
    public void createSession(
            Long userId,
            String sessionId,
            String fingerprint,
            String deviceName,
            String ip,
            String location,
            String userAgent) {

        // 👉 THÊM ĐOẠN NÀY: Dọn dẹp phiên cũ của cùng một thiết bị (nếu có)
        if (fingerprint != null && !fingerprint.isEmpty()) {
            repository.findByUserIdAndDeviceFingerprintAndStatus(
                    userId,
                    fingerprint,
                    UserSession.SessionStatus.ACTIVE).ifPresent(oldSession -> {
                        // Đổi trạng thái trong DB thành REVOKED
                        oldSession.setStatus(UserSession.SessionStatus.REVOKED);
                        repository.save(oldSession);

                        // Xóa luôn key của phiên cũ trong Redis
                        redisTemplate.delete(PREFIX + oldSession.getSessionId());
                    });
        }

        // ==========================================
        // KHÚC DƯỚI NÀY LÀ CODE CŨ GIỮ NGUYÊN
        // ==========================================
        UserSession session = UserSession.builder()
                .userId(userId)
                .sessionId(sessionId)
                .deviceFingerprint(fingerprint)
                .deviceName(deviceName)
                .ipAddress(ip)
                .location(location)
                .userAgent(userAgent)
                .loginTime(LocalDateTime.now())
                .lastAccessTime(LocalDateTime.now())
                .status(UserSession.SessionStatus.ACTIVE)
                .build();

        repository.save(session);

        redisTemplate.opsForValue().set(
                PREFIX + sessionId,
                "ACTIVE",
                Duration.ofDays(7));
    }

    // 2. Thêm cơ chế Fallback nếu Redis bị mất dữ liệu
    public boolean isSessionActive(String sessionId) {
        String status = redisTemplate.opsForValue().get(PREFIX + sessionId);

        if ("ACTIVE".equals(status)) {
            return true;
        }

        // Fallback: Query DB nếu Redis không có
        Optional<UserSession> dbSession = repository.findBySessionId(sessionId);
        if (dbSession.isPresent() && dbSession.get().getStatus() == UserSession.SessionStatus.ACTIVE) {
            // Nạp lại dữ liệu vào Redis để các request sau chạy nhanh hơn
            redisTemplate.opsForValue().set(PREFIX + sessionId, "ACTIVE", Duration.ofDays(7));
            return true;
        }

        return false;
    }

    public void refreshSession(String sessionId) {
        redisTemplate.expire(
                PREFIX + sessionId,
                Duration.ofDays(7));
    }

    // 3. Tích hợp TrustedDevice để lấy mốc thời gian MFA
    public List<DeviceInfoDTO> getActiveDevices(Long userId, String currentSessionId) {
        return repository
                .findByUserIdAndStatusOrderByLastAccessTimeDesc(
                        userId,
                        UserSession.SessionStatus.ACTIVE)
                .stream()
                .map(session -> {
                    // Query sang bảng TrustedDevice để tìm mốc MFA gần nhất
                    LocalDateTime lastVerifiedAt = trustedDeviceRepository
                            .findByUserIdAndDeviceFingerprint(userId, session.getDeviceFingerprint())
                            .map(TrustedDevice::getLastMfaVerifiedAt)
                            .orElse(null);

                    return DeviceInfoDTO.builder()
                            .sessionId(session.getSessionId())
                            .deviceFingerprint(session.getDeviceFingerprint()) // Bổ sung
                            .deviceName(session.getDeviceName())
                            .ipAddress(session.getIpAddress())
                            .location(session.getLocation()) // Bổ sung
                            .lastVerifiedAt(lastVerifiedAt) // Bổ sung
                            .loginTime(session.getLoginTime())
                            .lastAccessTime(session.getLastAccessTime())
                            .current(session.getSessionId().equals(currentSessionId))
                            .status(session.getStatus().name()) // Bổ sung
                            .build();
                })
                .toList();
    }

    // @Transactional
    // public void revokeSession(Long userId, String sessionId) {
    // UserSession session = repository
    // .findBySessionIdAndUserId(sessionId, userId)
    // .orElseThrow(() -> new RuntimeException("Session not found"));
    // // 👉 THÊM DÒNG NÀY: Ép JPA lưu trạng thái REVOKED xuống DB ngay lập tức
    // repository.save(session);
    // session.setStatus(UserSession.SessionStatus.REVOKED);
    // redisTemplate.delete(PREFIX + sessionId);

    // // 👉 BẮN TÍN HIỆU ĐÁ VĂNG XUỐNG BROWSER ĐANG CẦM SESSION NÀY
    // sseService.sendLogoutEvent(sessionId);
    // }

    @Transactional
    public void revokeSession(Long userId, String sessionId) {
        UserSession session = repository
                .findBySessionIdAndUserId(sessionId, userId)
                .orElseThrow(() -> new RuntimeException("Session not found"));

        // 1. Đổi trạng thái thành REVOKED TRƯỚC
        session.setStatus(UserSession.SessionStatus.REVOKED);

        // 2. Mới gọi lưu xuống DB (ép JPA chạy lệnh Update)
        repository.save(session);

        // 3. Xóa cache Redis
        redisTemplate.delete(PREFIX + sessionId);

        // 4. Bắn tín hiệu đá văng
        sseService.sendLogoutEvent(sessionId);
    }

    /**
     * 👉 Lấy mã vân tay thiết bị (Fingerprint) từ SessionId
     * Dùng để tìm xem Session này đang gắn với thiết bị vật lý nào
     */
    public String getFingerprintBySessionId(String sessionId) {
        return repository.findBySessionId(sessionId)
                .map(UserSession::getDeviceFingerprint)
                .orElse(null);
    }

    @Transactional
    public void revokeAllOtherSessions(Long userId, String currentSessionId) {
        List<UserSession> sessions = repository
                .findByUserIdAndStatusOrderByLastAccessTimeDesc(
                        userId,
                        UserSession.SessionStatus.ACTIVE);

        for (UserSession session : sessions) {
            if (!session.getSessionId().equals(currentSessionId)) {
                session.setStatus(UserSession.SessionStatus.REVOKED);
                redisTemplate.delete(PREFIX + session.getSessionId());
            }
        }
    }
}