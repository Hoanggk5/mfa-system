package com.mfasystem.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

/**
 * DTO hiển thị danh sách thiết bị đăng nhập
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DeviceInfoDTO {

    /**
     * ID phiên đăng nhập
     * Dùng để logout thiết bị cụ thể
     */
    private String sessionId;

    /**
     * Mã định danh thiết bị
     */
    private String deviceFingerprint;

    /**
     * Ví dụ: Chrome on Windows 11
     */
    private String deviceName;

    /**
     * Địa chỉ IP
     */
    private String ipAddress;

    /**
     * Ví dụ: Hue, Vietnam
     */
    private String location;

    /**
     * Lần xác thực MFA gần nhất
     */
    private LocalDateTime lastVerifiedAt;

    /**
     * Thời gian đăng nhập
     */
    private LocalDateTime loginTime;

    /**
     * Hoạt động gần nhất
     */
    private LocalDateTime lastAccessTime;

    /**
     * Có phải thiết bị hiện tại không
     */
    private boolean current;

    /**
     * ACTIVE / REVOKED / EXPIRED
     */
    private String status;
}