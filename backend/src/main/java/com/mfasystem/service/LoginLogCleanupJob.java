// package com.mfasystem.service;

// import com.mfasystem.repository.LoginLogRepository;
// import lombok.RequiredArgsConstructor;
// import lombok.extern.slf4j.Slf4j;
// import org.springframework.scheduling.annotation.Scheduled;
// import org.springframework.stereotype.Service;

// import java.time.LocalDateTime;

// @Service
// @RequiredArgsConstructor
// @Slf4j
// public class LoginLogCleanupJob {

// private final LoginLogRepository loginLogRepository;

// /**
// * Chạy tự động vào đúng 03:00:00 sáng mỗi ngày.
// * Cần đảm bảo file cấu hình chính (có @SpringBootApplication) đã
// * gắn @EnableScheduling
// */
// // @Scheduled(cron = "0 0 3 * * *")
// @Scheduled(initialDelay = 30000, fixedDelay = Long.MAX_VALUE)
// public void purgeOldLogs() {
// log.info("Bắt đầu Job dọn dẹp log đăng nhập cũ (Batch Delete)...");

// // Cột mốc: Giữ lại log của 30 ngày gần nhất, xóa những log cũ hơn
// LocalDateTime cutoffDate = LocalDateTime.now().minusDays(5);

// int deletedRows;
// int totalDeleted = 0;

// // Vòng lặp xúc rác từng lô
// do {
// // Xóa 500 dòng
// deletedRows = loginLogRepository.deleteOldLogsInBatches(cutoffDate);
// totalDeleted += deletedRows;

// // Nếu xóa đủ 500 dòng, chứng tỏ rác vẫn còn -> Cho hệ thống nghỉ 100ms trước
// // khi xóa lô tiếp theo
// if (deletedRows == 500) {
// try {
// Thread.sleep(100);
// } catch (InterruptedException e) {
// Thread.currentThread().interrupt(); // Best practice khi bắt
// InterruptedException
// log.error("Quá trình dọn rác bị gián đoạn!", e);
// break;
// }
// }

// } while (deletedRows == 500); // Dừng lại khi số rác xúc được ít hơn 500 (tức
// là đã cạn)

// log.info("Đã dọn dẹp xong. Tổng số log rác đã giải phóng: {}", totalDeleted);
// }
// }