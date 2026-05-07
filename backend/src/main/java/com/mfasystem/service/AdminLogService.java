package com.mfasystem.service;

import com.mfasystem.dto.admin.LoginLogDto;
import com.mfasystem.model.LoginLog;
import com.mfasystem.repository.LoginLogRepository;
import com.mfasystem.repository.UserRepository;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
import java.util.List;

@Service
@RequiredArgsConstructor
public class AdminLogService {

    private final LoginLogRepository loginLogRepository;
    private final UserRepository userRepository;

    public Page<LoginLogDto> getLogs(String startDate, String endDate, String search,
            String riskLevel, String action, int page, int size) {

        // 1. Ép kiểu Ngày tháng
        LocalDateTime start = LocalDate.parse(startDate).atStartOfDay();
        LocalDateTime end = LocalDate.parse(endDate).atTime(LocalTime.MAX);

        // 2. Xử lý Search
        String finalSearch = (search != null && !search.trim().isEmpty()) ? search : null;

        // 3. Dịch mức độ rủi ro (Risk Level) sang khoảng điểm
        Double minScore = null;
        Double maxScore = null;
        if (riskLevel != null && !riskLevel.trim().isEmpty()) {
            switch (riskLevel) {
                case "LOW":
                    maxScore = 39.9;
                    break;
                case "MEDIUM":
                    minScore = 40.0;
                    maxScore = 64.9;
                    break;
                case "HIGH":
                    minScore = 65.0;
                    break;
            }
        }

        // 4. Dịch hành động (Action) sang Enum Status của Entity
        LoginLog.Status finalStatus = null;
        if (action != null && !action.trim().isEmpty()) {
            switch (action) {
                case "ALLOW":
                    finalStatus = LoginLog.Status.SUCCESS;
                    break;
                case "CHALLENGE":
                    finalStatus = LoginLog.Status.MFA_CHALLENGE;
                    break;
                case "DENY":
                    finalStatus = LoginLog.Status.BLOCKED;
                    break;
            }
        }

        // 5. Phân trang & Query Database
        Pageable pageable = PageRequest.of(page, size, Sort.by(Sort.Direction.DESC, "loginTime"));
        Page<LoginLog> logs = loginLogRepository.findLogsWithFilters(start, end, finalSearch, minScore, maxScore,
                finalStatus, pageable);

        // 6. Map Entity sang DTO
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

        return logs.map(l -> {
            // Xử lý chuỗi Location từ Country và City
            String location = "Unknown";
            if (l.getCountry() != null) {
                location = l.getCity() != null ? l.getCity() + ", " + l.getCountry() : l.getCountry();
            }

            // Gán lại tên hành động cho UI React hiểu
            String actionUi = "ALLOW_BYPASS_MFA";
            if (l.getStatus() != null) {
                if (l.getStatus() == LoginLog.Status.MFA_CHALLENGE)
                    actionUi = "CHALLENGE_MFA_" + (l.getMfaMethod() != null ? l.getMfaMethod().name() : "TOTP");
                if (l.getStatus() == LoginLog.Status.BLOCKED || l.getStatus() == LoginLog.Status.FAILED)
                    actionUi = "DENY_LOCK_ACCOUNT";
            }
            // --- ĐOẠN XỬ LÝ LẤY ID VÀ TÊN EMAIL ---
            String emailName = "N/A";
            var userEntity = userRepository.findById(l.getUserId()).orElse(null);

            if (userEntity != null && userEntity.getEmail() != null) {
                String fullEmail = userEntity.getEmail();
                // Cắt lấy phần trước ký tự '@'
                if (fullEmail.contains("@")) {
                    emailName = fullEmail.split("@")[0];
                } else {
                    emailName = fullEmail;
                }
            }

            return LoginLogDto.builder()
                    .id(l.getId())
                    .time(l.getLoginTime() != null ? l.getLoginTime().format(formatter) : "")
                    .ipAddress(l.getIpAddress())
                    .location(location)
                    .riskScore(l.getRiskScore() != null ? l.getRiskScore() : 0.0)
                    .riskLevel(getRiskLevel(l.getRiskScore()))
                    .action(actionUi)
                    .aiReasons(
                            l.getFailureReason() != null ? Arrays.asList(l.getFailureReason().split(",")) : List.of())

                    .user(LoginLogDto.UserDto.builder()
                            .id(l.getUserId()) // Gửi ID về
                            .email(emailName) // Gửi cái tên (đã cắt @) về
                            .build())

                    .device(LoginLogDto.DeviceDto.builder()
                            .os(l.getOs() != null ? l.getOs() : "Unknown")
                            .browser(l.getBrowser() != null ? l.getBrowser() : "Unknown")
                            .deviceName(l.getDeviceType() != null ? l.getDeviceType() : "Unknown")
                            .build())
                    .build();

        });
    }

    // Hàm phụ trợ đánh giá Risk Level trả về cho Frontend
    private String getRiskLevel(Double score) {
        if (score == null)
            return "LOW";
        if (score >= 65.0)
            return "HIGH";
        if (score >= 40.0)
            return "MEDIUM";
        return "LOW";
    }
}