package com.mfasystem.controller.admin;

import com.mfasystem.dto.admin.AdminUserDTO;
import com.mfasystem.model.User;
import com.mfasystem.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/admin/users")
@RequiredArgsConstructor
public class AdminUserController {

    private final UserRepository userRepository;

    // 1. API lấy danh sách User
    @GetMapping
    public ResponseEntity<List<AdminUserDTO>> getAllUsers() {
        List<User> users = userRepository.findAll();

        List<AdminUserDTO> dtos = users.stream().map(u -> {
            // 1. Dùng đúng hàm Lombok sinh ra cho kiểu primitive boolean
            boolean isLocked = u.isLocked();
            boolean isMfa = u.isMfaEnabled();

            // 2. Xác định trạng thái
            String status = isLocked ? "Bị khóa" : "Hoạt động";

            // failCount là int nguyên thủy nên không cần check != null
            if (u.getFailCount() >= 3 && !isLocked) {
                status = "Đáng ngờ";
            }

            // 3. Xây dựng DTO
            return AdminUserDTO.builder()
                    .id(u.getId())
                    .name(u.getUsername())
                    .email(u.getEmail())
                    .role(u.getRole() != null ? u.getRole().name() : "USER")
                    .mfaEnabled(isMfa)
                    .isLocked(isLocked)
                    .status(status)
                    .lastLogin("Vừa xong")
                    .build();

        }).collect(Collectors.toList());

        return ResponseEntity.ok(dtos);
    }

    // 2. API Khóa / Mở khóa User
    @PostMapping("/{id}/toggle-lock")
    public ResponseEntity<?> toggleLock(@PathVariable Long id) {
        // Tìm User, nếu không thấy thì ném lỗi
        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Không tìm thấy người dùng"));

        // Lấy trạng thái khóa hiện tại (Không cần check null vì là boolean nguyên thủy)
        boolean currentLockStatus = user.isLocked();

        // Đảo ngược trạng thái (Ví dụ: đang false thì thành true)
        user.setLocked(!currentLockStatus);

        if (!currentLockStatus) {
            // Tức là User ĐANG HOẠT ĐỘNG -> ADMIN BẤM NÚT KHÓA
            user.setLockedReason("Bị khóa bởi Admin");
        } else {
            // Tức là User ĐANG BỊ KHÓA -> ADMIN BẤM NÚT MỞ KHÓA
            user.setLockedReason(null);
            user.setFailCount(0); // Tha bổng, reset số lần nhập sai mật khẩu về 0
        }

        userRepository.save(user);
        return ResponseEntity.ok().build();
    }
}