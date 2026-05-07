package com.mfasystem.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Index;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "login_logs", indexes = {
        // 1. Index tối ưu tìm kiếm phiên đăng nhập gần nhất (Hàm findFirst...)
        @Index(name = "idx_user_time", columnList = "user_id, login_time"),

        // 2. Index tối ưu tính năng Thiết bị tin cậy (Lưu ý: dùng device_fingerprint)
        @Index(name = "idx_user_device_status", columnList = "user_id, device_fingerprint, status")
})
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@Data
public class LoginLog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id")
    private Long userId;

    @Column(name = "login_time")
    private LocalDateTime loginTime;

    @Column(name = "ip_address")
    private String ipAddress;

    @Column(name = "user_agent")
    private String userAgent;

    @Column(name = "country")
    private String country;

    @Column(name = "city")
    private String city;

    @Column(name = "device_fingerprint")
    private String deviceFingerprint;

    @Column(name = "device_type")
    private String deviceType;

    @Column(name = "browser")
    private String browser;

    @Column(name = "os")
    private String os;

    @Enumerated(EnumType.STRING)
    @Column(name = "status")
    private Status status;

    @Enumerated(EnumType.STRING)
    @Column(name = "mfa_method")
    private MfaMethod mfaMethod;

    @Column(name = "risk_score")
    private Double riskScore;

    @Column(name = "is_anomaly")
    private Boolean isAnomaly;

    @Column(name = "fail_attempts")
    private Integer failAttempts;

    @Column(name = "failure_reason")
    private String failureReason;

    @Column(name = "geo_distance_km")
    private BigDecimal geoDistanceKm;
    // Thêm trường này vào để biết cảnh báo đã được tắt hay chưa
    @Column(name = "is_resolved", nullable = false, columnDefinition = "boolean default false")
    private boolean isResolved = false;

    public enum Status {
        SUCCESS, FAILED, BLOCKED, MFA_CHALLENGE
    }

    public enum MfaMethod {
        EMAIL, TOTP, NONE
    }
}