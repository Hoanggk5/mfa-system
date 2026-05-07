package com.mfasystem.model;

import jakarta.persistence.*;
import lombok.*;
import java.time.LocalDate;

@Entity
@Table(name = "login_daily_summary", uniqueConstraints = {
        @UniqueConstraint(columnNames = { "user_id", "summary_date" })
})
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LoginDailySummary {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_id")
    private Long userId;

    @Column(name = "summary_date")
    private LocalDate summaryDate;

    @Column(name = "success_count")
    private Integer successCount;

    @Column(name = "common_ip")
    private String commonIp;

    @Column(name = "common_device_fingerprint")
    private String commonDeviceFingerprint;
}