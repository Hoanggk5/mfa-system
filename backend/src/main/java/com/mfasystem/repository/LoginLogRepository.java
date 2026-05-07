package com.mfasystem.repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.mfasystem.model.LoginLog;

import jakarta.transaction.Transactional;

public interface LoginLogRepository extends JpaRepository<LoginLog, Long> {
        // Hàm lấy log cuối cùng của user (Bạn đã có sẵn)
        LoginLog findFirstByUserIdOrderByLoginTimeDesc(Long userId);

        LoginLog findFirstByUserIdAndStatusOrderByLoginTimeDesc(Long userId, LoginLog.Status status);

        Optional<LoginLog> findTopByUserIdAndStatusOrderByLoginTimeDesc(
                        Long userId, LoginLog.Status status);

        // 1. Dùng GROUP_CONCAT và DISTINCT để gom các IP/Thiết bị khác nhau thành 1
        // chuỗi
        @Query(value = "SELECT user_id, COUNT(id) as success_count, " +
                        "GROUP_CONCAT(DISTINCT ip_address) as common_ips, " +
                        "GROUP_CONCAT(DISTINCT device_fingerprint) as common_devices " +
                        "FROM login_logs " +
                        "WHERE login_time >= :start AND login_time < :end " +
                        "AND status = 'SUCCESS' AND is_anomaly = false " +
                        "GROUP BY user_id", nativeQuery = true)
        List<Object[]> aggregateYesterdayLogs(@Param("start") LocalDateTime start, @Param("end") LocalDateTime end);

        // Dùng cho Job Dọn rác
        @Transactional
        @Modifying
        @Query(value = "DELETE FROM login_logs WHERE login_time < :cutoff AND status = 'SUCCESS' AND is_anomaly = false LIMIT 500", nativeQuery = true)
        int deleteOldLogsInBatches(@Param("cutoff") LocalDateTime cutoff);

        // Kiểm tra xem user này đã từng đăng nhập SUCCESS trên thiết bị này trong vòng
        // X ngày qua chưa?
        boolean existsByUserIdAndDeviceFingerprintAndStatusAndLoginTimeAfter(
                        Long userId,
                        String deviceFingerprint,
                        LoginLog.Status status, // Hoặc LoginLog.Status status nếu bạn dùng Enum
                        LocalDateTime thresholdDate);

        // Tìm 5 bản ghi gần nhất của một User, sắp xếp theo thời gian giảm dần
        List<LoginLog> findTop5ByUserIdOrderByLoginTimeDesc(Long userId);

        // Lấy log đăng nhập MỚI NHẤT của một thiết bị cụ thể để lấy OS, Browser, IP
        Optional<LoginLog> findFirstByUserIdAndDeviceFingerprintOrderByLoginTimeDesc(Long userId,
                        String deviceFingerprint);

        // Dùng cho Bảng
        List<LoginLog> findTop50ByUserIdOrderByLoginTimeDesc(Long userId);

        // Dùng cho Biểu đồ
        List<LoginLog> findByUserIdAndLoginTimeAfterOrderByLoginTimeDesc(Long userId, LocalDateTime time);

        // Tìm bản ghi bất thường (isAnomaly = true) và chưa được giải quyết (isResolved
        // = false) gần nhất
        Optional<LoginLog> findFirstByUserIdAndIsAnomalyTrueAndIsResolvedFalseOrderByLoginTimeDesc(Long userId);

        // Lấy các cảnh báo chưa xử lý của 1 user
        List<LoginLog> findByUserIdAndIsAnomalyTrueAndIsResolvedFalseOrderByLoginTimeDesc(Long userId);

        // Đếm số lượng cảnh báo chưa đọc để hiện badge (số đỏ) trên quả chuông
        long countByUserIdAndIsAnomalyTrueAndIsResolvedFalse(Long userId);

        // Đánh dấu tất cả các cảnh báo bảo mật chưa xử lý của một người dùng là đã xử
        // lý
        @Modifying
        @Transactional
        @Query("UPDATE LoginLog l SET l.isResolved = true WHERE l.userId = :userId AND l.isAnomaly = true AND l.isResolved = false")
        void resolveAllAlertsByUserId(Long userId);

        // 4. Thêm hàm này để Đánh dấu "Đã hiểu" cho TỪNG thông báo cụ thể
        @Modifying
        @Transactional
        @Query("UPDATE LoginLog l SET l.isResolved = true WHERE l.id = :logId AND l.userId = :userId AND l.isAnomaly = true")
        void resolveAlertById(@Param("logId") Long logId, @Param("userId") Long userId);

        // Đếm số log theo user + trạng thái trong khoảng thời gian gần đây (dùng cho
        // phát hiện brute force / bất thường)
        int countByUserIdAndStatusAndLoginTimeAfter(Long userId, LoginLog.Status status, LocalDateTime time);

        // Kiểm tra user đã từng đăng nhập thành công từ IP này chưa (dùng để xác định
        // IP quen / IP lạ)
        boolean existsByUserIdAndIpAddressAndStatus(Long userId, String ipAddress, LoginLog.Status status);

        // 1. Đếm số lần đăng nhập sau một khoảng thời gian
        int countByUserIdAndLoginTimeAfter(Long userId, LocalDateTime time);

        // 2. Tính trung bình Risk Score bằng câu lệnh SQL custom (@Query)
        @Query("SELECT AVG(l.riskScore) FROM LoginLog l WHERE l.userId = :userId AND l.loginTime >= :time")
        Double getAverageRiskScoreByUserIdAndDate(@Param("userId") Long userId, @Param("time") LocalDateTime time);

        // 3. Đếm số cảnh báo chưa xử lý
        // (Giả sử bạn dùng status 'BLOCKED' và 'MFA_CHALLENGE' làm cảnh báo)
        @Query("SELECT COUNT(l) FROM LoginLog l WHERE l.userId = :userId AND l.status IN ('BLOCKED', 'MFA_CHALLENGE')")
        int countUnresolvedAlerts(@Param("userId") Long userId);

        // Đếm số lượng đăng nhập bị AI cảnh báo hoặc chặn (status là MFA_CHALLENGE hoặc
        // BLOCKED) trong một khoảng thời gian
        long countByStatusInAndLoginTimeBetween(List<String> statuses, LocalDateTime start, LocalDateTime end);

        // 3 Hàm đếm phân bổ Risk Score
        long countByRiskScoreLessThan(int score);

        long countByRiskScoreBetween(int minScore, int maxScore);

        long countByRiskScoreGreaterThanEqual(int score);

        // Đếm tổng số lượt đăng nhập trong 1 khoảng thời gian
        long countByLoginTimeBetween(LocalDateTime start, LocalDateTime end);

        // Spring Data sẽ tự động ghép lệnh LIKE và BEWEEN để lọc dữ liệu + Phân trang
        @Query("SELECT l FROM LoginLog l WHERE " +
                        "(l.loginTime BETWEEN :start AND :end) AND " +
                        // Chỉ tìm kiếm theo IP hoặc Thiết bị (Vì bạn không map Object User, không thể
                        // JOIN lấy email ở đây được)
                        "(:search IS NULL OR l.ipAddress LIKE CONCAT('%', :search, '%') OR l.deviceType LIKE CONCAT('%', :search, '%')) AND "
                        +
                        "(:minScore IS NULL OR l.riskScore >= :minScore) AND " +
                        "(:maxScore IS NULL OR l.riskScore <= :maxScore) AND " +
                        // So sánh với Enum Status chuẩn xác
                        "(:status IS NULL OR l.status = :status)")
        Page<LoginLog> findLogsWithFilters(
                        @Param("start") LocalDateTime start,
                        @Param("end") LocalDateTime end,
                        @Param("search") String search,
                        @Param("minScore") Double minScore,
                        @Param("maxScore") Double maxScore,
                        @Param("status") LoginLog.Status status,
                        Pageable pageable);
}
