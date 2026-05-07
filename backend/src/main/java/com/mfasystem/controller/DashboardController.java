package com.mfasystem.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.mfasystem.dto.ApiResponse;
import com.mfasystem.dto.DashboardSummaryDto;
import com.mfasystem.dto.LogEntryDTO;
import com.mfasystem.model.LoginLog;
import com.mfasystem.repository.LoginLogRepository;
import com.mfasystem.security.jwt.JwtTokenProvider;
import com.mfasystem.service.DashboardService;
import com.mfasystem.service.LoginLogService;

import jakarta.servlet.http.HttpServletRequest;
import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/dashboard")
@RequiredArgsConstructor
public class DashboardController {

        private final LoginLogRepository loginLogRepository;
        private final JwtTokenProvider jwtTokenProvider;
        private final LoginLogService loginLogService;

        private final DashboardService dashboardService;

        @GetMapping("/summary")
        public ResponseEntity<?> getSummary(HttpServletRequest request) {
                // 1. Lấy chuỗi Authorization từ Header
                String authHeader = request.getHeader("Authorization");

                if (authHeader == null || !authHeader.startsWith("Bearer ")) {
                        return ResponseEntity.status(401).body(ApiResponse.error("Missing token"));
                }

                // 2. Cắt lấy token và giải mã ra userId
                String token = authHeader.substring(7);
                Long currentUserId = jwtTokenProvider.getUserIdFromToken(token, "ACCESS_TOKEN");

                // 3. Truyền userId thật vào Service
                DashboardSummaryDto summary = dashboardService.getSummary(currentUserId);

                // 4. Trả về kết quả
                Map<String, Object> response = new HashMap<>();
                response.put("success", true);
                response.put("data", summary);
                return ResponseEntity.ok(response);
        }

        @GetMapping("/recent-logs")
        public ResponseEntity<ApiResponse<List<LogEntryDTO>>> getRecentLogs(HttpServletRequest request) {

                String authHeader = request.getHeader("Authorization");

                if (authHeader == null || !authHeader.startsWith("Bearer ")) {
                        return ResponseEntity.status(401)
                                        .body(ApiResponse.error("Missing token"));
                }

                String token = authHeader.substring(7);

                Long currentUserId = jwtTokenProvider.getUserIdFromToken(
                                token,
                                "ACCESS_TOKEN");

                List<LoginLog> logs = loginLogRepository
                                .findTop5ByUserIdOrderByLoginTimeDesc(currentUserId);

                List<LogEntryDTO> dtoList = logs.stream().map(log -> LogEntryDTO.builder()
                                .time(log.getLoginTime() != null ? log.getLoginTime().toString() : "")
                                .device(log.getBrowser() + " / " + log.getOs())
                                .ipAddress(log.getIpAddress())
                                .location(log.getCity() != null ? log.getCity() : "Unknown")
                                .riskScore(log.getRiskScore() != null ? log.getRiskScore().doubleValue() : 0.0)
                                .status(log.getStatus() != null ? log.getStatus().toString() : "UNKNOWN")
                                .build()).toList();

                return ResponseEntity.ok(
                                ApiResponse.success("Lấy recent logs thành công", dtoList));
        }

        @GetMapping("/security-alerts")
        public ResponseEntity<?> getSecurityAlerts(HttpServletRequest request) {
                // 1. Lấy chuỗi Authorization từ Header (ví dụ: "Bearer eyJhbG...")
                String authHeader = request.getHeader("Authorization");

                if (authHeader == null || !authHeader.startsWith("Bearer ")) {
                        return ResponseEntity.status(401).body(new ApiResponse(false, "Unauthorized", null));
                }

                // 2. Cắt bỏ chữ "Bearer " để lấy Token thô
                String token = authHeader.substring(7);

                // 3. Sử dụng hàm của bạn để lấy UserId (đảm bảo loại token là ACCESS_TOKEN)
                Long userId = jwtTokenProvider.getUserIdFromToken(token, "ACCESS_TOKEN");

                // 4. Lấy danh sách cảnh báo từ Service
                List<LoginLog> alerts = loginLogService.getUnresolvedAlerts(userId);

                return ResponseEntity.ok(new ApiResponse(true, "Success", alerts));
        }

        @PutMapping("/security-alerts/resolve")
        public ResponseEntity<?> resolveSecurityAlerts(HttpServletRequest request) {
                // 1. Lấy chuỗi Authorization từ Header
                String authHeader = request.getHeader("Authorization");

                if (authHeader == null || !authHeader.startsWith("Bearer ")) {
                        return ResponseEntity.status(401).body(new ApiResponse(false, "Unauthorized", null));
                }

                // 2. Lấy Token thô và UserId
                String token = authHeader.substring(7);
                Long userId = jwtTokenProvider.getUserIdFromToken(token, "ACCESS_TOKEN");

                // 3. Gọi Service để đánh dấu đã đọc
                loginLogService.resolveAllAlerts(userId);

                // 4. Trả về thông báo thành công
                return ResponseEntity.ok(new ApiResponse(true, "Đã đánh dấu tất cả là an toàn", null));
        }

        // 🚩 THÊM HÀM NÀY VÀO ĐỂ XÓA TỪNG THÔNG BÁO (Chú ý chữ {id})
        @PutMapping("/security-alerts/resolve/{id}")
        public ResponseEntity<?> resolveSingleAlert(@PathVariable("id") Long logId, HttpServletRequest request) {
                // 1. Lấy chuỗi Authorization từ Header
                String authHeader = request.getHeader("Authorization");

                if (authHeader == null || !authHeader.startsWith("Bearer ")) {
                        return ResponseEntity.status(401).body(new ApiResponse(false, "Unauthorized", null));
                }

                // 2. Lấy Token thô
                String token = authHeader.substring(7);

                // 3. Lấy UserId từ Token
                Long userId = jwtTokenProvider.getUserIdFromToken(token, "ACCESS_TOKEN");

                // 4. Gọi Service để đánh dấu đã hiểu cho ĐÚNG THÔNG BÁO CÓ ID ĐÓ
                loginLogService.resolveSingleAlert(logId, userId);

                return ResponseEntity.ok(new ApiResponse(true, "Đã xử lý cảnh báo", null));
        }
}