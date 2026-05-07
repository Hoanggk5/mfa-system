package com.mfasystem.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder // 👉 Thêm cái này để dùng hàm build()
@NoArgsConstructor
@AllArgsConstructor
public class LogEntryDTO {
    private String time;
    private String device;
    private String ipAddress;
    private String location;
    private Double riskScore;
    private String status;
}