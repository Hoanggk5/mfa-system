import random
from datetime import datetime, timedelta

def generate_sql_script(num_records=1000):
    user_ids = [1, 2, 3, 4, 5]
    browsers = ["Chrome", "Edge", "Firefox", "Safari"]
    os_list = ["Windows", "MacOS", "Linux", "iOS", "Android"]
    cities = [("Hanoi", "Vietnam"), ("Da Nang", "Vietnam"), ("Ho Chi Minh", "Vietnam"), 
              ("Ashburn", "United States"), ("Tokyo", "Japan")]
    
    sql_statements = ["USE `mfadb`;\n"]
    
    for _ in range(num_records):
        days_ago = random.randint(0, 30)
        hour = random.randint(0, 23)
        login_time = datetime.now() - timedelta(days=days_ago)
        login_time = login_time.replace(hour=hour, minute=random.randint(0,59))
        time_str = login_time.strftime('%Y-%m-%d %H:%M:%S')

        fail_attempts = random.choice([0, 0, 0, 1, 2, 3])
        is_new_device = random.choice([0, 1])
        is_new_ip = random.choice([0, 1])
        
        # Điểm AI & Lý do
        risk_score = 0
        reasons = []
        if is_new_device: 
            risk_score += 40
            reasons.append("New device not recognized")
        if hour < 5: 
            risk_score += 15
            reasons.append("Login at unusual hours")
        if fail_attempts > 0: 
            risk_score += fail_attempts * 10
            reasons.append(f"{fail_attempts} recent failed login attempts")
        if is_new_ip: 
            risk_score += 10
            reasons.append("Unrecognized IP address")
            
        is_anomaly = 1 if risk_score > 60 else 0
        failure_reason = ", ".join(reasons) if reasons else "Normal login behavior"

        if is_anomaly: 
            status = 'BLOCKED'
        elif risk_score >= 30: 
            status = 'MFA_CHALLENGE'
        else: 
            status = 'SUCCESS'
            
        user_id = random.choice(user_ids)
        city, country = random.choice(cities)
        
        sql = f"""INSERT INTO `login_logs` 
(`user_id`, `login_time`, `ip_address`, `user_agent`, `device_fingerprint`, `device_type`, `browser`, `os`, `status`, `risk_score`, `is_anomaly`, `fail_attempts`, `failure_reason`, `created_at`, `location`, `city`, `country`) 
VALUES 
({user_id}, '{time_str}', '192.168.1.{random.randint(1,255)}', 'Mock Agent', 'fp_{random.randint(100,999)}', 'Computer', '{random.choice(browsers)}', '{random.choice(os_list)}', '{status}', {risk_score}, {is_anomaly}, {fail_attempts}, '{failure_reason}', '{time_str}', '{city}, {country}', '{city}', '{country}');"""
        sql_statements.append(sql)

    with open("mock_login_logs.sql", "w", encoding="utf-8") as f:
        f.write("\n".join(sql_statements))
    print("=> Hoàn tất tạo dữ liệu vào file 'mock_login_logs.sql'.")

generate_sql_script(1000)