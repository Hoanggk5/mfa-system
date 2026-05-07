package com.mfasystem.dto.admin;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class AdminUserDTO {
    private Long id;
    private String name;
    private String email;
    private String role;
    private boolean mfaEnabled;
    private boolean isLocked;
    private Double riskScore; // Điểm rủi ro trung bình (có thể null nếu chưa đăng nhập bao giờ)
    private String lastLogin; // Thời gian đăng nhập cuối
    private String status; // "Hoạt động", "Bị khóa", "Đáng ngờ"
}