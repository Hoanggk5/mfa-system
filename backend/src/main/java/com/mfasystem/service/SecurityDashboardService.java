package com.mfasystem.service;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

import org.springframework.stereotype.Service;

import com.mfasystem.dto.LoginHistoryDTO;
// import com.mfasystem.dto.LoginHistoryStatsDTO;
import com.mfasystem.model.LoginLog;
import com.mfasystem.repository.LoginLogRepository;

import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class SecurityDashboardService {

    private final LoginLogRepository loginLogRepository;

    // ======================================================================
    // 1. DÀNH CHO BẢNG: LẤY 50 LỊCH SỬ GẦN NHẤT
    // ======================================================================
    public List<LoginHistoryDTO> getLoginHistory(Long userId) {
        // Lấy 50 lịch sử gần nhất của User này
        List<LoginLog> logs = loginLogRepository.findTop50ByUserIdOrderByLoginTimeDesc(userId);

        // 👉 SỬA Ở ĐÂY: Thêm kiểu dữ liệu (LoginLog log) vào trước mũi tên
        return logs.stream().limit(50).map((LoginLog log) -> {
            String browser = log.getBrowser() != null ? log.getBrowser() : "Unknown";
            String os = log.getOs() != null ? log.getOs() : "Unknown";

            String city = log.getCity() != null ? log.getCity() : "";
            String country = log.getCountry() != null ? log.getCountry() : "";
            String location = (city.isEmpty() && country.isEmpty()) ? "Không xác định"
                    : city + (country.isEmpty() ? "" : ", " + country);

            return LoginHistoryDTO.builder()
                    .loginTime(log.getLoginTime())
                    .deviceOs(browser + " / " + os)
                    .ipAddress(log.getIpAddress())
                    .location(location)
                    .mfaMethod(log.getMfaMethod() != null ? log.getMfaMethod().name() : "Bỏ qua")
                    .riskScore(log.getRiskScore() != null ? log.getRiskScore().doubleValue() : 0.0)
                    .status(log.getStatus() != null ? log.getStatus().name() : "UNKNOWN")
                    .build();
        }).collect(Collectors.toList());
    }

    // ======================================================================
    // 2. DÀNH CHO BIỂU ĐỒ: THỐNG KÊ 30 NGÀY QUA
    // ======================================================================
    // public LoginHistoryStatsDTO getLoginHistoryStats(Long userId) {
    // LocalDateTime thirtyDaysAgo = LocalDateTime.now().minusDays(30);

    // // Lấy log trong 30 ngày, ưu tiên cái mới nhất lên đầu để dễ tìm lần fail gần
    // // nhất
    // List<LoginLog> recentLogs = loginLogRepository
    // .findByUserIdAndLoginTimeAfterOrderByLoginTimeDesc(userId, thirtyDaysAgo);

    // int success = 0;
    // int failed = 0;
    // LoginLog latestFailedLog = null;

    // for (LoginLog log : recentLogs) {
    // if (LoginLog.Status.SUCCESS.equals(log.getStatus())) {
    // success++;
    // } else if (LoginLog.Status.FAILED.equals(log.getStatus()) ||
    // LoginLog.Status.BLOCKED.equals(log.getStatus())) {
    // failed++;
    // // Lấy bản ghi thất bại đầu tiên gặp được (vì list đã sort DESC)
    // if (latestFailedLog == null) {
    // latestFailedLog = log;
    // }
    // }
    // }

    // String lastFailedDate = null;
    // String lastFailedLocation = null;

    // if (latestFailedLog != null) {
    // DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM");
    // lastFailedDate = latestFailedLog.getLoginTime().format(formatter);

    // String city = latestFailedLog.getCity() != null ? latestFailedLog.getCity() :
    // "Không xác định";
    // String country = latestFailedLog.getCountry() != null ?
    // latestFailedLog.getCountry() : "";
    // lastFailedLocation = country.isEmpty() ? city : city + ", " + country;
    // }

    // return LoginHistoryStatsDTO.builder()
    // .successCount(success)
    // .failedCount(failed)
    // .lastFailedDate(lastFailedDate)
    // .lastFailedLocation(lastFailedLocation)
    // .build();
    // }
}