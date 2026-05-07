package com.mfasystem.repository;

import java.time.LocalDateTime;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mfasystem.model.User;

public interface UserRepository extends JpaRepository<User, Long> {
    boolean existsByUsername(String username);

    boolean existsByEmail(String email);

    Optional<User> findByUsername(String username);

    Optional<User> findByEmail(String email);

    // Đếm số lượng user mới tạo sau một mốc thời gian (ví dụ: tuần này)
    long countByCreatedAtAfter(LocalDateTime date);

    // Đếm số tài khoản chưa bật MFA (mfaEnabled = false hoặc 0)
    long countByMfaEnabledFalse();

    // Đếm số tài khoản đang bị khóa
    long countByIsLockedTrue();
}