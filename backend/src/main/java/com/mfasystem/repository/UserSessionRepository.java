package com.mfasystem.repository;

import com.mfasystem.model.UserSession;
import org.springframework.data.jpa.repository.*;
import org.springframework.data.repository.query.Param;

import java.util.*;

public interface UserSessionRepository extends JpaRepository<UserSession, Long> {

    Optional<UserSession> findBySessionId(String sessionId);

    Optional<UserSession> findBySessionIdAndStatus(
            String sessionId,
            UserSession.SessionStatus status);

    Optional<UserSession> findBySessionIdAndUserId(
            String sessionId,
            Long userId);

    List<UserSession> findByUserIdAndStatusOrderByLastAccessTimeDesc(
            Long userId,
            UserSession.SessionStatus status);

    @Modifying
    @Query("""
                UPDATE UserSession s
                SET s.status = 'REVOKED'
                WHERE s.userId = :userId
                  AND s.sessionId <> :currentSessionId
                  AND s.status = 'ACTIVE'
            """)
    void revokeAllOtherSessions(
            @Param("userId") Long userId,
            @Param("currentSessionId") String currentSessionId);

    Optional<UserSession> findByUserIdAndDeviceFingerprintAndStatus(
            Long userId,
            String deviceFingerprint,
            UserSession.SessionStatus status);
}