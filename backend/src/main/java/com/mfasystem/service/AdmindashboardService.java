package com.mfasystem.service;

import com.mfasystem.dto.admin.AdminDashboardStatsDto;
import com.mfasystem.repository.LoginLogRepository;
import com.mfasystem.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Service
@RequiredArgsConstructor
public class AdmindashboardService {

    private final UserRepository userRepository;
    private final LoginLogRepository loginLogRepository;

    public AdminDashboardStatsDto getDashboardStats() {

        long totalUsers = userRepository.count();

        LocalDateTime sevenDaysAgo = LocalDateTime.now().minusDays(7);
        long newUsersThisWeek = userRepository.countByCreatedAtAfter(sevenDaysAgo);

        long mfaDisabledCount = userRepository.countByMfaEnabledFalse();
        long mfaEnabledCount = totalUsers - mfaDisabledCount;

        double mfaRate = totalUsers > 0
                ? Math.round(((double) mfaEnabledCount / totalUsers * 100) * 10.0) / 10.0
                : 0.0;

        long lockedAccounts = userRepository.countByIsLockedTrue();

        LocalDateTime startOfToday = LocalDateTime.of(LocalDate.now(), LocalTime.MIN);
        LocalDateTime endOfToday = LocalDateTime.of(LocalDate.now(), LocalTime.MAX);

        List<String> warningStatuses = Arrays.asList("MFA_CHALLENGE", "BLOCKED");

        long warningsToday = loginLogRepository.countByStatusInAndLoginTimeBetween(
                warningStatuses,
                startOfToday,
                endOfToday);

        LocalDateTime startOfYesterday = startOfToday.minusDays(1);
        LocalDateTime endOfYesterday = endOfToday.minusDays(1);

        long warningsYesterday = loginLogRepository.countByStatusInAndLoginTimeBetween(
                warningStatuses,
                startOfYesterday,
                endOfYesterday);

        long warningIncrease = warningsToday - warningsYesterday;

        // ĐẾM SỐ LƯỢNG RISK SCORE TỪ BẢNG LOGIN_LOGS
        long lowRisk = loginLogRepository.countByRiskScoreLessThan(40);
        long mediumRisk = loginLogRepository.countByRiskScoreBetween(40, 64);
        long highRisk = loginLogRepository.countByRiskScoreGreaterThanEqual(65);

        // TÍNH TOÁN DỮ LIỆU ĐĂNG NHẬP 7 NGÀY QUA
        List<Integer> loginTrends = new ArrayList<>();
        List<String> loginLabels = new ArrayList<>();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM"); // Định dạng ngày: 07/05

        for (int i = 6; i >= 0; i--) {
            // Lấy ngày thứ i trong quá khứ
            LocalDate date = LocalDate.now().minusDays(i);
            LocalDateTime startOfDay = date.atTime(LocalTime.MIN);
            LocalDateTime endOfDay = date.atTime(LocalTime.MAX);

            // Đếm số log đăng nhập trong ngày đó
            long count = loginLogRepository.countByLoginTimeBetween(startOfDay, endOfDay);

            loginTrends.add((int) count);
            loginLabels.add(date.format(formatter));
        }
        return AdminDashboardStatsDto.builder()
                .totalUsers(totalUsers)
                .newUsersThisWeek(newUsersThisWeek)
                .mfaRate(mfaRate)
                .mfaDisabledCount(mfaDisabledCount)
                .warningsToday(warningsToday)
                .warningIncrease(warningIncrease)
                .lockedAccounts(lockedAccounts)
                .lowRiskCount(lowRisk)
                .mediumRiskCount(mediumRisk)
                .highRiskCount(highRisk)
                .loginTrends(loginTrends)
                .loginLabels(loginLabels)
                .build();
    }
}