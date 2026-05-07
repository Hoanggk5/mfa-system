package com.mfasystem.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder // 👉 Thêm cái này để dùng hàm build()
@NoArgsConstructor
@AllArgsConstructor
public class VerifySetupRequest {
    public String secret; // Secret mà React đang giữ
    public String otpCode; // 6 số người dùng gõ
}
