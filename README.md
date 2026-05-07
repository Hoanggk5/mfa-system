# Hệ thống MFA & Đánh giá Rủi ro AI (MFA System)

Dự án này là một hệ thống Xác thực đa yếu tố (Multi-Factor Authentication - MFA) kết hợp với Trí tuệ nhân tạo (AI) để phân tích hành vi đăng nhập. Dựa vào các thông số như thời gian, địa chỉ IP, thiết bị và lịch sử đăng nhập lỗi, hệ thống sẽ chấm điểm rủi ro và tự động yêu cầu xác minh MFA nếu phát hiện bất thường.

## Kiến trúc dự án

Hệ thống được chia thành 3 module chính:

- **Backend (`/backend`)**: Xây dựng bằng Java Spring Boot, cung cấp các RESTful API, quản lý User, Session và kết nối với Database.
- **AI Engine (`/ai-engine`)**: Xây dựng bằng Python FastAPI, chứa model Machine Learning (`risk_model.pkl`) để chấm điểm rủi ro cho mỗi phiên đăng nhập.
- **Frontend (`/mfa-frontend`)**: Xây dựng bằng React.js, cung cấp giao diện người dùng, Dashboard thống kê, và cơ chế bảo mật trên trình duyệt.

---

## Yêu cầu môi trường (Prerequisites)

Để chạy dự án, máy tính của bạn cần cài đặt sẵn:

- **Java 17** hoặc mới hơn (và Maven).
- **Node.js (v16+)** và npm/yarn.
- **Python 3.8+**.
- **Redis Server** (sử dụng để quản lý Session và Rate Limiting).
- **Hệ quản trị CSDL** (MySQL hoặc PostgreSQL tùy cấu hình Backend của bạn).

---

## Hướng dẫn cài đặt và khởi chạy

### Bước 1: Khởi chạy Database & Redis

1. Đảm bảo **Redis server** đang chạy trên máy của bạn ở cổng mặc định `6379`.
2. Tạo một Database trống cho dự án (VD: `mfa_db`).

### Bước 2: Cài đặt và chạy AI Engine (Python)

AI Engine cần được chạy để Backend có thể gọi API chấm điểm rủi ro.

Mở Terminal, di chuyển vào thư mục `ai-engine`:

```bash
cd ai-engine
```

Khởi tạo môi trường ảo và cài đặt thư viện:

```bash
python -m venv venv

# Kích hoạt môi trường ảo
# Trên Windows:
.\venv\Scripts\activate
# Trên Mac/Linux:
source venv/bin/activate

# Cài đặt các thư viện cần thiết
pip install fastapi uvicorn pydantic joblib scikit-learn
```

_(Lưu ý: Cần chắc chắn bạn đã có file `risk_model.pkl` ở trong thư mục này. Nếu chưa có, hãy chạy file training để tạo model trước)._

Khởi chạy server AI:

```bash
python main.py
```

👉 _AI Engine sẽ chạy tại: `http://localhost:8000`_

### Bước 3: Cài đặt và chạy Backend (Spring Boot)

Mở một Terminal mới, di chuyển vào thư mục `backend`:

```bash
cd backend
```

_(Tùy chọn: Bạn nhớ kiểm tra file `application.yml` hoặc `application.properties` trong `src/main/resources` để đảm bảo thông tin đăng nhập Database và Redis là chính xác)._

Chạy ứng dụng bằng Maven:

```bash
mvn clean install
mvn spring-boot:run
```

👉 _Backend sẽ chạy tại: `http://localhost:8080`_

### Bước 4: Cài đặt và chạy Frontend (React)

Mở một Terminal mới, di chuyển vào thư mục `mfa-frontend`:

```bash
cd mfa-frontend

# Cài đặt thư viện
npm install

# Khởi chạy môi trường dev
npm run dev
# (Hoặc npm start tùy vào cách cấu hình vite/create-react-app của dự án)
```

👉 _Giao diện ứng dụng thường sẽ chạy tại: `http://localhost:5173` hoặc `http://localhost:3000` (Terminal sẽ báo đường link chính xác)._

---

## Trình tự tắt dự án

Để tắt dự án hoàn toàn, bạn hãy vào từng Terminal đang chạy và nhấn tổ hợp phím `Ctrl + C`.
