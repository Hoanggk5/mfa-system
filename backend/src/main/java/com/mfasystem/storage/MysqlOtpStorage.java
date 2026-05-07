// package com.mfasystem.storage;

// import java.time.LocalDateTime;
// import java.util.List;
// import java.util.Optional;

// import org.springframework.stereotype.Service;

// import com.mfasystem.model.MfaToken;
// import com.mfasystem.repository.MfaTokenRepository;

// import lombok.RequiredArgsConstructor;

// // @Service
// @RequiredArgsConstructor
// public class MysqlOtpStorage implements OtpStorage {

// private final MfaTokenRepository repo;

// @Override
// public void saveOtp(Long userId, String otp, int ttlSeconds) {
// // 1. Vô hiệu hóa tất cả các OTP cũ chưa sử dụng (tránh rác DB)
// List<MfaToken> oldTokens = repo.findValidTokens(userId);
// for (MfaToken t : oldTokens) {
// t.setUsed(true);
// }
// repo.saveAll(oldTokens);

// // 2. Tạo OTP mới
// MfaToken token = new MfaToken();
// token.setUserId(userId);
// token.setOtp(otp);
// token.setExpiresAt(LocalDateTime.now().plusSeconds(ttlSeconds));
// token.setUsed(false);
// repo.save(token);
// }

// @Override
// public Optional<String> getOtp(Long userId) {
// List<MfaToken> tokens = repo.findValidTokens(userId);

// if (tokens.isEmpty())
// return Optional.empty();

// // Lấy token mới nhất
// MfaToken token = tokens.get(0);

// if (token.getExpiresAt().isBefore(LocalDateTime.now()))
// return Optional.empty();

// return Optional.of(token.getOtp());
// }

// @Override
// public void deleteOtp(Long userId) {
// List<MfaToken> tokens = repo.findValidTokens(userId);
// for (MfaToken t : tokens) {
// t.setUsed(true);
// }
// repo.saveAll(tokens);
// }
// }