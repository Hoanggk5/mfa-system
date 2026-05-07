package com.mfasystem.model;

import java.time.LocalDateTime;

import org.hibernate.annotations.CreationTimestamp;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "users")
@Getter
@Setter
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String username;

    private String email;

    private String phone;

    @Column(name = "password_hash")
    private String passwordHash;

    private String fullName;

    @Enumerated(EnumType.STRING)
    private Role role = Role.USER;

    private boolean isActive = false;

    @Column(name = "mfa_enabled")
    private boolean mfaEnabled = false;

    @Column(name = "mfa_secret")
    private String mfaSecret;

    @Enumerated(EnumType.STRING)
    private MfaType mfaType = MfaType.EMAIL;

    private boolean isLocked = false;
    private String lockedReason;

    private int failCount = 0;

    private LocalDateTime lastLoginAt;

    // 🔥 QUAN TRỌNG
    private boolean emailVerified = false;

    private boolean phoneVerified = false;
    @CreationTimestamp
    @Column(updatable = true)
    private LocalDateTime createdAt;
}