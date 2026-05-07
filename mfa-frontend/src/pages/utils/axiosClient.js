import axios from "axios";

// Khởi tạo một instance của axios
const axiosClient = axios.create({
  baseURL: "http://localhost:8080", // Đổi thành port Backend của bạn nếu khác
  headers: {
    "Content-Type": "application/json",
  },
});

// ==============================================================
// BƯỚC QUAN TRỌNG NHẤT: INTERCEPTOR REQUEST
// Trước khi bất kỳ API nào được gửi đi, nó sẽ chạy qua đoạn code này
// ==============================================================
axiosClient.interceptors.request.use(
  (config) => {
    // 1. Lấy thẻ Access Token từ trong bộ nhớ trình duyệt
    const token = localStorage.getItem("accessToken");

    // 2. Nếu có thẻ, thì nhét nó vào phần Header theo chuẩn "Bearer"
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }

    // 3. Đừng quên gửi theo mã thiết bị (Dành cho chức năng Device Trust của bạn)
    const deviceId = localStorage.getItem("deviceFingerprint");
    if (deviceId) {
      // Tùy cách bạn cấu hình Backend, có thể gửi qua Header hoặc Body
      // config.headers['X-Device-Fingerprint'] = deviceId;
    }

    return config;
  },
  (error) => {
    return Promise.reject(error);
  },
);

// ==============================================================
// XỬ LÝ LỖI TRẢ VỀ TỪ SERVER (TÙY CHỌN NHƯNG RẤT NÊN CÓ)
// ==============================================================
axiosClient.interceptors.response.use(
  (response) => {
    return response;
  },
  (error) => {
    // Nếu Backend báo lỗi 401 (Hết hạn Token) hoặc 403 (Bị cấm)
    if (
      error.response &&
      (error.response.status === 401 || error.response.status === 403)
    ) {
      console.warn("Token hết hạn hoặc không hợp lệ. Vui lòng đăng nhập lại!");

      // Cú pháp xóa token cũ đi
      // localStorage.removeItem("accessToken");

      // Nếu muốn xịn hơn, bạn có thể gọi API Refresh Token ở đây.
      // Còn tạm thời, nếu dính lỗi thì cứ đẩy user về trang Login:
      // window.location.href = '/login';
    }
    return Promise.reject(error);
  },
);

export default axiosClient;
