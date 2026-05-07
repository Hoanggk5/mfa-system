package com.mfasystem.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

import com.fasterxml.jackson.annotation.JsonFormat;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LoginHistoryDTO {
    @JsonFormat(shape = JsonFormat.Shape.STRING, pattern = "yyyy-MM-dd HH:mm:ss", timezone = "Asia/Ho_Chi_Minh")
    private LocalDateTime loginTime;
    private String deviceOs; // Ghép từ Browser + OS
    private String ipAddress;
    private String location; // Ghép từ City + Country
    private String mfaMethod; // TOTP, EMAIL, hoặc Không
    private Double riskScore;
    private String status; // SUCCESS, FAILED, BLOCKED
}