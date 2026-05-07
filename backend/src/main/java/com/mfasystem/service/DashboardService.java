package com.mfasystem.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import com.mfasystem.dto.DashboardSummaryDto;
import com.mfasystem.model.User;
import com.mfasystem.repository.LoginLogRepository;
import com.mfasystem.repository.UserRepository;

import java.time.LocalDateTime;

@Service
@RequiredArgsConstructor
public class DashboardService {

    private final UserRepository userRepository;
    private final LoginLogRepository loginLogRepository;

    public DashboardSummaryDto getSummary(Long userId) {
        // 1. Lấy thông tin User để check MFA
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        boolean mfaEnabled = user.isMfaEnabled();
        int securityHealth = mfaEnabled ? 100 : 50;

        // 2. Tính số lượt đăng nhập trong 30 ngày qua
        LocalDateTime thirtyDaysAgo = LocalDateTime.now().minusDays(30);
        int loginCount30Days = loginLogRepository.countByUserIdAndLoginTimeAfter(userId, thirtyDaysAgo);

        // 3. Tính điểm Risk Score trung bình trong 30 ngày
        Double avgRisk = loginLogRepository.getAverageRiskScoreByUserIdAndDate(userId, thirtyDaysAgo);
        double averageRiskScore = avgRisk != null ? Math.round(avgRisk * 100.0) / 100.0 : 0.0;

        // 4. Đếm số cảnh báo chưa giải quyết (Ví dụ: trạng thái BLOCKED hoặc
        // MFA_CHALLENGE mà chưa read)
        // Lưu ý: Nếu bạn có trường isRead hoặc resolved trong DB thì dùng nó.
        int unreadAlerts = loginLogRepository.countUnresolvedAlerts(userId);

        // 5. Tính % xu hướng (Tạm thời mock 12%, nếu bạn muốn làm thật thì đếm thêm số
        // log từ 60-30 ngày trước rồi chia tỷ lệ)
        int loginTrendPercent = 12;

        return DashboardSummaryDto.builder()
                .securityHealth(securityHealth)
                .isMfaEnabled(mfaEnabled)
                .loginCount30Days(loginCount30Days)
                .loginTrendPercent(loginTrendPercent)
                .averageRiskScore(averageRiskScore)
                .unreadAlerts(unreadAlerts)
                .build();
    }
}