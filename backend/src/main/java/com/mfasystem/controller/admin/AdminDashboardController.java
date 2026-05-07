package com.mfasystem.controller.admin;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import lombok.RequiredArgsConstructor;

import com.mfasystem.dto.admin.AdminDashboardStatsDto;
import com.mfasystem.service.AdmindashboardService;

@RestController
@RequestMapping("/api/admin/dashboard")
@RequiredArgsConstructor
// @PreAuthorize("hasRole('ADMIN')")
public class AdminDashboardController {

    // Inject Service vào Controller

    private final AdmindashboardService adminDashboardService;

    @GetMapping("/stats")
    public ResponseEntity<AdminDashboardStatsDto> getDashboardStats() {
        // Lấy dữ liệu ĐỘNG trực tiếp từ Database thông qua Service
        AdminDashboardStatsDto realStats = adminDashboardService.getDashboardStats();

        return ResponseEntity.ok(realStats);
    }
}