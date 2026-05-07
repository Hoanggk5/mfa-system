package com.mfasystem.controller;

import java.security.Principal;
import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.mfasystem.dto.ApiResponse;
import com.mfasystem.dto.LoginHistoryDTO;
import com.mfasystem.service.SecurityDashboardService;

import lombok.RequiredArgsConstructor;

@RestController
@RequestMapping("/api/security")
@RequiredArgsConstructor
public class HistoryLoginController {

    private final SecurityDashboardService securityDashboardService;

    @GetMapping("/login-history")
    public ResponseEntity<ApiResponse<List<LoginHistoryDTO>>> getLoginHistory(Principal principal) {
        Long userId = Long.parseLong(principal.getName());
        List<LoginHistoryDTO> history = securityDashboardService.getLoginHistory(userId);
        return ResponseEntity.ok(ApiResponse.success("Success", history));
    }
}
