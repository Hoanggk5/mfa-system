package com.mfasystem.repository;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.mfasystem.model.TrustedDevice;

public interface TrustedDeviceRepository extends JpaRepository<TrustedDevice, Long> {
    Optional<TrustedDevice> findByUserIdAndDeviceFingerprint(Long userId, String fingerprint);

    // Lấy tất cả thiết bị của một user
    List<TrustedDevice> findByUserId(Long userId);

    // Xóa một thiết bị cụ thể
    void deleteByUserIdAndDeviceFingerprint(Long userId, String deviceFingerprint);

    // Xóa tất cả CÁC THIẾT BỊ KHÁC (trừ thiết bị hiện tại đang dùng)
    void deleteByUserIdAndDeviceFingerprintNot(Long userId, String deviceFingerprint);

    /**
     * Kiểm tra thiết bị đã tồn tại trong danh sách trusted hay chưa.
     */
    boolean existsByUserIdAndDeviceFingerprint(
            Long userId,
            String deviceFingerprint);
}
