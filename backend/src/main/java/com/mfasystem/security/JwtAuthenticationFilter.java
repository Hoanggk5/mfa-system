package com.mfasystem.security;

import com.mfasystem.security.jwt.JwtTokenProvider;
import com.mfasystem.service.UserSessionService;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.List;

@Component
@RequiredArgsConstructor
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private final JwtTokenProvider jwtTokenProvider;
    private final UserSessionService userSessionService;

    @Override
    protected void doFilterInternal(
            HttpServletRequest request,
            HttpServletResponse response,
            FilterChain filterChain) throws ServletException, IOException {

        String token = extractToken(request);

        // Không có token -> bỏ qua
        if (token == null) {
            filterChain.doFilter(request, response);
            return;
        }

        try {
            // 1. Parse JWT
            Long userId = jwtTokenProvider.getUserIdFromToken(
                    token,
                    "ACCESS_TOKEN");

            String sessionId = jwtTokenProvider.getSessionIdFromToken(token);

            // 2. Kiểm tra session còn hoạt động
            if (sessionId == null ||
                    !userSessionService.isSessionActive(sessionId)) {

                response.sendError(
                        HttpServletResponse.SC_UNAUTHORIZED,
                        "Phiên đăng nhập đã hết hạn hoặc bị thu hồi");
                return;
            }

            // 3. Lưu sessionId cho controller
            request.setAttribute("sessionId", sessionId);

            // 4. Tạo Authentication
            UsernamePasswordAuthenticationToken authentication = new UsernamePasswordAuthenticationToken(
                    userId,
                    null,
                    List.of(
                            new SimpleGrantedAuthority("ROLE_USER")));

            SecurityContextHolder.getContext()
                    .setAuthentication(authentication);

        } catch (Exception ex) {
            response.sendError(
                    HttpServletResponse.SC_UNAUTHORIZED,
                    "Token không hợp lệ");
            return;
        }

        filterChain.doFilter(request, response);
    }

    /**
     * Hỗ trợ cả:
     * - Authorization Header (REST API)
     * - Query Param token (SSE)
     */
    private String extractToken(HttpServletRequest request) {
        String header = request.getHeader("Authorization");

        if (header != null && header.startsWith("Bearer ")) {
            return header.substring(7);
        }

        // Hỗ trợ Server-Sent Events
        String token = request.getParameter("token");
        if (token != null && !token.isBlank()) {
            return token;
        }

        return null;
    }

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        String path = request.getServletPath();

        return path.startsWith("/api/auth/")
                || path.startsWith("/ws/");
    }
}