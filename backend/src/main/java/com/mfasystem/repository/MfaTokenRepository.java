package com.mfasystem.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import com.mfasystem.model.MfaToken;

public interface MfaTokenRepository extends JpaRepository<MfaToken, Long> {

    // Lấy danh sách token chưa dùng, sắp xếp mới nhất lên đầu để tránh lỗi
    // NonUniqueResultException
    @Query("SELECT t FROM MfaToken t WHERE t.userId = :userId AND t.isUsed = false ORDER BY t.id DESC")
    List<MfaToken> findValidTokens(Long userId);
}