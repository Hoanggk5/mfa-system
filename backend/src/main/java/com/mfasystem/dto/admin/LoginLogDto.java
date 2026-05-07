package com.mfasystem.dto.admin;

import lombok.Builder;
import lombok.Data;
import java.util.List;

@Data
@Builder
public class LoginLogDto {
    private Long id;
    private String time;
    private String ipAddress;
    private String location;
    private Double riskScore;
    private String riskLevel;
    private String action;
    private List<String> aiReasons;

    // Object chứa thông tin người dùng
    private UserDto user;

    // Object chứa thông tin thiết bị
    private DeviceDto device;

    // --- CÁC CLASS NỘI BỘ (NESTED CLASSES) ---

    @Data
    @Builder
    public static class UserDto {
        private Long id; // 🔥 THÊM DÒNG NÀY VÀO ĐÂY
        private String email;
        private String fullName;
    }

    @Data
    @Builder
    public static class DeviceDto {
        private String os;
        private String browser;
        private String deviceName;
    }
}