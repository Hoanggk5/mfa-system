package com.mfasystem.service;

import com.mfasystem.model.TrustedDevice;
import com.mfasystem.repository.TrustedDeviceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class TrustedDeviceService {

    private final TrustedDeviceRepository trustedDeviceRepository;

    /**
     * 1. Kiểm tra thiết bị có đang được tin tưởng hay không
     */
    public boolean isDeviceTrusted(Long userId, String fingerprint) {
        if (fingerprint == null || fingerprint.isEmpty())
            return false;
        return trustedDeviceRepository.existsByUserIdAndDeviceFingerprint(userId, fingerprint);
    }

    /**
     * 3. Gỡ bỏ 1 thiết bị cụ thể (Dùng khi "Thu hồi" 1 máy lạ)
     * 👉 Sau khi gọi hàm này, máy đó đăng nhập lại BẮT BUỘC phải nhập TOTP
     */
    @Transactional // 🚩 BẮT BUỘC: Để Spring có quyền xóa dữ liệu trong DB
    public void removeTrustedDevice(Long userId, String fingerprint) {
        if (fingerprint != null) {
            trustedDeviceRepository.deleteByUserIdAndDeviceFingerprint(userId, fingerprint);
        }
    }

    /**
     * 4. Gỡ bỏ tất cả các thiết bị khác, trừ thiết bị hiện tại
     */
    @Transactional
    public void removeAllOtherTrustedDevices(Long userId, String currentFingerprint) {
        if (currentFingerprint != null) {
            trustedDeviceRepository.deleteByUserIdAndDeviceFingerprintNot(userId, currentFingerprint);
        }
    }
}