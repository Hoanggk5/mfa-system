package com.mfasystem.service;

import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;
import java.io.IOException;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Service
public class SseService {

    // Map lưu trữ kết nối của từng sessionId
    private final Map<String, SseEmitter> emitters = new ConcurrentHashMap<>();

    // 1. Client gọi hàm này để kết nối
    public SseEmitter subscribe(String sessionId) {
        // Đặt timeout vô hạn
        SseEmitter emitter = new SseEmitter(Long.MAX_VALUE);

        emitters.put(sessionId, emitter);

        // Xử lý khi kết nối bị ngắt
        emitter.onCompletion(() -> emitters.remove(sessionId));
        emitter.onTimeout(() -> emitters.remove(sessionId));
        emitter.onError((e) -> emitters.remove(sessionId));

        return emitter;
    }

    // 2. Server gọi hàm này để "đá văng" Client
    public void sendLogoutEvent(String sessionId) {
        SseEmitter emitter = emitters.get(sessionId);
        if (emitter != null) {
            try {
                // Gửi sự kiện tên là "LOGOUT" xuống Frontend
                emitter.send(SseEmitter.event().name("LOGOUT").data("Phiên của bạn đã bị thu hồi"));
                emitter.complete(); // Đóng kết nối
            } catch (IOException e) {
                emitters.remove(sessionId);
            }
        }
    }
}