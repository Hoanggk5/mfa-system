package com.mfasystem.dto;

import lombok.Data;
import java.util.List;

@Data
public class RiskResponseDto {
    private int risk_score;
    private boolean is_anomaly;
    private String risk_level; // LOW, MEDIUM, HIGH
    private List<String> analysis_reasons;
}