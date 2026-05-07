package com.mfasystem.repository;

import com.mfasystem.model.LoginDailySummary;
import org.springframework.data.jpa.repository.JpaRepository;
import java.time.LocalDate;

public interface LoginDailySummaryRepository extends JpaRepository<LoginDailySummary, Long> {
    LoginDailySummary findByUserIdAndSummaryDate(Long userId, LocalDate summaryDate);
}