package com.mfasystem.service;

import com.mfasystem.model.LoginDailySummary;
import com.mfasystem.repository.LoginDailySummaryRepository;
import com.mfasystem.repository.LoginLogRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Service
@RequiredArgsConstructor
@Slf4j
public class LoginLogManagementJob {

    private final LoginLogRepository loginLogRepository;
    private final LoginDailySummaryRepository summaryRepository;

    // @Scheduled(cron = "0 30 2 * * *") // Chạy vào 2:30 sáng mỗi ngày
    @Scheduled(fixedDelay = 30000) // 30 giây chạy 1 lần
    public void runDailyManagement() {
        log.info("Start the log management process: Group and clean up junk files...");

        // ==========================================
        // BƯỚC 1: GOM NHÓM DỮ LIỆU CỦA NGÀY HÔM QUA
        // ==========================================
        LocalDateTime yesterdayStart = LocalDate.now().minusDays(1).atStartOfDay();
        LocalDateTime yesterdayEnd = yesterdayStart.plusDays(1);

        List<Object[]> results = loginLogRepository.aggregateYesterdayLogs(yesterdayStart, yesterdayEnd);

        for (Object[] row : results) {
            Long userId = (Long) row[0];
            LocalDate summaryDate = yesterdayStart.toLocalDate();
            int successCount = ((Number) row[1]).intValue();
            String commonIp = (String) row[2];
            String commonDevice = (String) row[3];

            // 1. Kiểm tra xem đã có bản ghi Summary của user này trong ngày hôm qua chưa?
            LoginDailySummary existingSummary = summaryRepository.findByUserIdAndSummaryDate(userId, summaryDate);

            if (existingSummary != null) {
                // 2a. NẾU CÓ RỒI -> Cập nhật số liệu mới (Update)
                existingSummary.setSuccessCount(successCount);
                existingSummary.setCommonIp(commonIp);
                existingSummary.setCommonDeviceFingerprint(commonDevice);

                summaryRepository.save(existingSummary);
            } else {
                // 2b. NẾU CHƯA CÓ -> Tạo bản ghi mới (Insert)
                LoginDailySummary newSummary = LoginDailySummary.builder()
                        .userId(userId)
                        .summaryDate(summaryDate)
                        .successCount(successCount)
                        .commonIp(commonIp)
                        .commonDeviceFingerprint(commonDevice)
                        .build();

                summaryRepository.save(newSummary);
            }
        }
        log.info("The records have been grouped/updated together: {}", results.size());

        // ==========================================
        // BƯỚC 2: XÓA LOG RÁC (Giữ lại 5 ngày)
        // ==========================================
        LocalDateTime cutoffDate = LocalDateTime.now().minusDays(5);
        int deletedRows;
        int totalDeleted = 0;

        do {
            deletedRows = loginLogRepository.deleteOldLogsInBatches(cutoffDate);
            totalDeleted += deletedRows;

            if (deletedRows == 500) {
                try {
                    Thread.sleep(100);
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                    log.error("The cleanup process has been interrupted!", e);
                    break;
                }
            }
        } while (deletedRows == 500);

        log.info("Process complete. Total raw logs deleted: {}", totalDeleted);
    }
}