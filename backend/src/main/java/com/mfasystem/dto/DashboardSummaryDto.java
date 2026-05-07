package com.mfasystem.dto;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class DashboardSummaryDto {
    private int securityHealth;
    private boolean isMfaEnabled;
    private int loginCount30Days;
    private int loginTrendPercent;
    private double averageRiskScore;
    private int unreadAlerts;
}