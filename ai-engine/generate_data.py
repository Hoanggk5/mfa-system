import pandas as pd
import random

def generate_login_data(num_records=2000):
    data = []

    for _ in range(num_records):
        hour_of_day = random.randint(0, 23)
        fail_attempts = random.choice([0, 0, 0, 1, 2, 3, 4])
        is_new_device = random.choice([0, 0, 0, 1])
        is_new_ip = random.choice([0, 0, 1])

        risk_score = 0

        if is_new_device:
            risk_score += 40
        if hour_of_day < 5:
            risk_score += 15
        if fail_attempts > 0:
            risk_score += fail_attempts * 10
        if is_new_ip:
            risk_score += 10

        # Thêm noise để AI học linh hoạt hơn
        noise = random.random()

        if risk_score > 60 or (risk_score > 40 and noise > 0.7):
            is_anomaly = 1
        else:
            is_anomaly = 0

        data.append([hour_of_day, fail_attempts, is_new_device, is_new_ip, is_anomaly])

    return pd.DataFrame(data, columns=['hour_of_day', 'fail_attempts', 'is_new_device', 'is_new_ip', 'is_anomaly'])

print("Đang tạo 2000 dòng dữ liệu...")
df = generate_login_data(2000)
df.to_csv("login_data.csv", index=False)
print("=> Tạo thành công file 'login_data.csv'!")