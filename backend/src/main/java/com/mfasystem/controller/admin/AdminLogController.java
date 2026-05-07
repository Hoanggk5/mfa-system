package com.mfasystem.controller.admin;

import com.mfasystem.dto.admin.LoginLogDto;
import com.mfasystem.service.AdminLogService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin/logs")
@RequiredArgsConstructor
public class AdminLogController {

    private final AdminLogService adminLogService;

    @GetMapping
    public ResponseEntity<Page<LoginLogDto>> getLogs(
            @RequestParam String startDate,
            @RequestParam String endDate,
            @RequestParam(required = false) String search,
            @RequestParam(required = false) String riskLevel,
            @RequestParam(required = false) String action,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {

        // Giao toàn bộ việc tính toán và lấy dữ liệu cho Service
        Page<LoginLogDto> logs = adminLogService.getLogs(
                startDate, endDate, search, riskLevel, action, page, size);

        return ResponseEntity.ok(logs);
    }
}