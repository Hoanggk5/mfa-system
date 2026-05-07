package com.mfasystem.security.jwt;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.SignatureAlgorithm;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import com.mfasystem.model.User;

import java.security.Key;
import java.util.Date;

@Component
public class JwtTokenProvider {

    @Value("${jwt.secret}")
    private String jwtSecret;

    private final long ACCESS_TOKEN_EXPIRATION = 3600000; // 1 giờ
    private final long REFRESH_TOKEN_EXPIRATION = 604800000; // 7 ngày
    private final long MFA_SESSION_EXPIRATION = 300000; // 5 phút

    // Hàm phụ trợ để mã hóa jwtSecret thành đối tượng Key chuẩn của JJWT bản mới
    private Key getSigningKey() {
        byte[] keyBytes = Decoders.BASE64.decode(jwtSecret);
        return Keys.hmacShaKeyFor(keyBytes);
    }

    // // Tạo Access Token dùng cho các API thông thường
    // public String generateAccessToken(User user) {
    // return Jwts.builder()
    // .setSubject(Long.toString(user.getId()))
    // .claim("token_type", "ACCESS_TOKEN")
    // .setIssuedAt(new Date())
    // .setExpiration(new Date(System.currentTimeMillis() +
    // ACCESS_TOKEN_EXPIRATION))
    // .signWith(getSigningKey(), SignatureAlgorithm.HS512) // Đã sửa
    // .compact();
    // }
    // 👉 1. Cập nhật hàm tạo Access Token: Thêm tham số sessionId
    public String generateAccessToken(User user, String sessionId) {
        return Jwts.builder()
                .setSubject(Long.toString(user.getId()))
                .claim("token_type", "ACCESS_TOKEN")
                .claim("sessionId", sessionId) // 👉 DÒNG QUAN TRỌNG NHẤT: Lưu ID phiên vào Token
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + ACCESS_TOKEN_EXPIRATION))
                .signWith(getSigningKey(), SignatureAlgorithm.HS512)
                .compact();
    }

    // 👉 2. Thêm hàm phụ trợ này để Lớp Filter (JwtAuthenticationFilter) lấy được
    // sessionId ra kiểm tra
    public String getSessionIdFromToken(String token) {
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(getSigningKey())
                .build()
                .parseClaimsJws(token)
                .getBody();

        // Trích xuất claim "sessionId" dưới dạng String
        return claims.get("sessionId", String.class);
    }

    // Tạo Refresh Token (hiệu lực lâu hơn, dùng để lấy Access Token mới)
    public String generateRefreshToken(User user) {
        return Jwts.builder()
                .setSubject(Long.toString(user.getId()))
                .claim("token_type", "REFRESH_TOKEN")
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + REFRESH_TOKEN_EXPIRATION))
                .signWith(getSigningKey(), SignatureAlgorithm.HS512) // Đã sửa
                .compact();
    }

    // Tạo Session Token chỉ dùng cho API /verify-mfa
    public String generateMfaSessionToken(User user) {
        return Jwts.builder()
                .setSubject(Long.toString(user.getId()))
                .claim("token_type", "MFA_SESSION")
                .setIssuedAt(new Date())
                .setExpiration(new Date(System.currentTimeMillis() + MFA_SESSION_EXPIRATION))
                .signWith(getSigningKey(), SignatureAlgorithm.HS512) // Đã sửa
                .compact();
    }

    // Lấy UserId từ token và xác nhận đúng loại token
    public Long getUserIdFromToken(String token, String expectedTokenType) {
        // Sử dụng parserBuilder thay vì parser bị deprecated
        Claims claims = Jwts.parserBuilder()
                .setSigningKey(getSigningKey())
                .build()
                .parseClaimsJws(token)
                .getBody();

        String tokenType = claims.get("token_type", String.class);
        if (!expectedTokenType.equals(tokenType)) {
            throw new IllegalArgumentException("Invalid token type");
        }

        return Long.parseLong(claims.getSubject());
    }
}