package com.mfasystem.service;

import org.springframework.stereotype.Service;
import com.mfasystem.repository.TrustedDeviceRepository;
import lombok.RequiredArgsConstructor;

@Service
@RequiredArgsConstructor
public class RiskAssessmentService {

    private final TrustedDeviceRepository trustedDeviceRepository;

    // Hàm chấm điểm rủi ro: Chỉ tập trung vào "Thiết bị lạ"
    public RiskResult evaluateRisk(Long userId, String fingerprint) {
        // Nếu không có userId (ví dụ nhập sai email ngay từ đầu) thì không có rủi ro
        if (userId == null) {
            return new RiskResult(0.0, false);
        }

        // KIỂM TRA THIẾT BỊ LẠ
        // Truy vấn DB xem mã fingerprint này đã được user lưu là tin cậy chưa?
        boolean isTrusted = trustedDeviceRepository.existsByUserIdAndDeviceFingerprint(userId, fingerprint);

        if (!isTrusted) {
            // NẾU LÀ MÁY LẠ (VD: Trình duyệt mới, Tab ẩn danh)
            // -> Chấm 0.8 điểm (80% rủi ro) và bật cờ Bất thường (Anomaly = true)
            return new RiskResult(0.8, true);
        }

        // NẾU LÀ MÁY QUEN
        // -> Rủi ro 0%, Anomaly = false
        return new RiskResult(0.0, false);
    }

    // Class phụ để trả về 2 kết quả cùng lúc
    public record RiskResult(double riskScore, boolean isAnomaly) {
    }
}