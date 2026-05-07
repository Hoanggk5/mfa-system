import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import accuracy_score, classification_report
import joblib

print("1. Đang đọc dữ liệu từ file login_data.csv...")
# Đọc dữ liệu
df = pd.read_csv('login_data.csv')

# Tách Đặc trưng (X) và Nhãn (y)
X = df[['hour_of_day', 'fail_attempts', 'is_new_device', 'is_new_ip']]
y = df['is_anomaly']

# Chia dữ liệu thành 2 tập: 80% để Học (Train) và 20% để Thi (Test)
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

print("2. Đang huấn luyện bộ não AI (Random Forest)...")
# Khởi tạo mô hình Rừng ngẫu nhiên
model = RandomForestClassifier(n_estimators=100, max_depth=5, random_state=42)

# Cho AI học
model.fit(X_train, y_train)

print("3. Đang làm bài kiểm tra đánh giá năng lực AI...")
# Dùng tập Test để xem AI đoán chuẩn không
y_pred = model.predict(X_test)
accuracy = accuracy_score(y_test, y_pred)

print(f"\n=> ĐỘ CHÍNH XÁC CỦA MÔ HÌNH: {accuracy * 100:.2f}%\n")
print("Báo cáo chi tiết:")
print(classification_report(y_test, y_pred))

print("4. Đang xuất file mô hình...")
# Lưu mô hình lại để dùng trong FastAPI
joblib.dump(model, 'risk_model.pkl')
print("=> Đã lưu thành công file 'risk_model.pkl'. Sẵn sàng tích hợp vào hệ thống!")