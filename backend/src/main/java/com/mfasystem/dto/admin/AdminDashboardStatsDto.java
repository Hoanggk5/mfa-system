package com.mfasystem.dto.admin;

import java.util.List;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AdminDashboardStatsDto {
    private long totalUsers;
    private long newUsersThisWeek;

    private double mfaRate; // Tính theo % (ví dụ: 94.5)
    private long mfaDisabledCount;

    private long warningsToday; // Đếm số log có risk_level = MEDIUM/HIGH trong ngày
    private long warningIncrease; // So sánh với hôm qua

    private long lockedAccounts;
    // THÊM 3 BIẾN NÀY ĐỂ LÀM BIỂU ĐỒ RISK SCORE
    private long lowRiskCount; // Risk Score < 40
    private long mediumRiskCount; // Risk Score từ 40 đến 64
    private long highRiskCount; // Risk Score >= 65

    // THÊM 2 BIẾN CHO BIỂU ĐỒ ĐƯỜNG (LINE CHART)
    private List<Integer> loginTrends;
    private List<String> loginLabels;

}