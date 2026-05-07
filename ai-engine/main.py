# from fastapi import FastAPI, Request
# from fastapi.exceptions import RequestValidationError
# from fastapi.responses import JSONResponse
# from pydantic import BaseModel
# import logging

# app = FastAPI(title="MFA Risk Engine AI", version="2.0")
# logging.basicConfig(level=logging.INFO)

# # =========================
# # REQUEST MODEL
# # =========================
# class LoginRequest(BaseModel):
#     user_id: int
#     hour_of_day: int
#     is_new_device: bool
#     fail_attempts: int
#     is_new_ip: bool

# # =========================
# # DEBUG VALIDATION ERROR
# # =========================
# @app.exception_handler(RequestValidationError)
# async def validation_exception_handler(request: Request, exc: RequestValidationError):
#     logging.error(f"❌ Validation error: {exc.errors()}")
#     return JSONResponse(status_code=422, content={"detail": exc.errors()})

# # =========================
# # AI RISK ENGINE
# # =========================
# @app.post("/api/ai/calculate-risk")
# def calculate_risk(data: LoginRequest):

#     risk_score = 0
#     reasons = []

#     # 1. Device
#     if data.is_new_device:
#         risk_score += 25
#         reasons.append("Thiết bị mới")

#     # 2. Time
#     if data.hour_of_day < 5:
#         risk_score += 10
#         reasons.append("Đăng nhập giờ khuya")

#     # 3. Failed attempts (QUAN TRỌNG)
#     if data.fail_attempts >= 5:
#         risk_score += 50
#         reasons.append("Brute-force suspected")
#     elif data.fail_attempts >= 3:
#         risk_score += 30
#         reasons.append("Multiple failed attempts")
#     elif data.fail_attempts > 0:
#         risk_score += 15
#         reasons.append("Previous failed attempts")

#     # 4. IP
#     if data.is_new_ip:
#         risk_score += 15
#         reasons.append("IP lạ")

#     # Bonus: combo nguy hiểm
#     if data.is_new_device and data.is_new_ip:
#         risk_score += 10
#         reasons.append("Thiết bị + IP đều lạ")

#     risk_score = min(100, risk_score)

#     # =========================
#     # LEVEL
#     # =========================
#     if risk_score >= 90:
#         risk_level = "CRITICAL"
#     elif risk_score >= 70:
#         risk_level = "HIGH"
#     elif risk_score >= 40:
#         risk_level = "MEDIUM"
#     else:
#         risk_level = "LOW"

#     return {
#         "risk_score": risk_score,
#         "risk_level": risk_level,
#         "is_anomaly": risk_score >= 70,
#         "analysis_reasons": reasons
#     }

# # =========================
# # RUN
# # =========================
# if __name__ == "__main__":
#     import uvicorn
#     uvicorn.run(app, host="0.0.0.0", port=8000)
from fastapi import FastAPI, Request
from fastapi.exceptions import RequestValidationError
from fastapi.responses import JSONResponse
from pydantic import BaseModel
import joblib
import warnings

warnings.filterwarnings("ignore")

app = FastAPI(title="MFA Risk Engine AI", version="2.0")

# ==========================================================
# 1. LOAD MODEL (chỉ chạy 1 lần khi start server)
# ==========================================================
print("Loading AI model from risk_model.pkl...")
try:
    model = joblib.load("risk_model.pkl")
    print("✅ Model loaded successfully!")
except FileNotFoundError:
    print("❌ Model file not found! Please run training first.")
    model = None


# ==========================================================
# REQUEST MODEL
# ==========================================================
class LoginRequest(BaseModel):
    user_id: int
    hour_of_day: int
    is_new_device: bool
    fail_attempts: int
    is_new_ip: bool


# ==========================================================
# VALIDATION ERROR HANDLER
# ==========================================================
@app.exception_handler(RequestValidationError)
async def validation_exception_handler(request: Request, exc: RequestValidationError):
    print(f"❌ Invalid request from backend: {exc.errors()}")
    return JSONResponse(status_code=422, content={"detail": exc.errors()})


# ==========================================================
# AI RISK API
# ==========================================================
@app.post("/api/ai/calculate-risk")
def calculate_risk(data: LoginRequest):
    reasons = []

    # A. CHUYỂN ĐỔI INPUT → FORMAT CHO MODEL
    # Thứ tự phải giống lúc train:
    # ['hour_of_day', 'fail_attempts', 'is_new_device', 'is_new_ip']
    features = [[
        data.hour_of_day,
        data.fail_attempts,
        int(data.is_new_device),
        int(data.is_new_ip)
    ]]

    # B. DỰ ĐOÁN (fallback nếu model lỗi)
  # B. DỰ ĐOÁN (fallback nếu model lỗi)
    if model is None:
        risk_score = 50
    else:
        risk_probability = model.predict_proba(features)[0][1]
        risk_score = int(risk_probability * 100)

    # ==========================================================
    # 🔥 BƯỚC MỚI: BUSINESS RULE OVERRIDE (ÉP LUẬT CỨNG)
    # Dù AI tính ra điểm thấp, nhưng nếu vi phạm rule cốt lõi
    # thì phải đôn điểm lên để ép Backend gọi MFA.
    # ==========================================================
    
    # 1. Nếu là THIẾT BỊ MỚI -> Bắt buộc rủi ro tối thiểu là MEDIUM (ép điểm >= 40)
    if data.is_new_device:
        risk_score = max(risk_score, 40)
        
    # 2. Nếu là IP MỚI -> Bắt buộc rủi ro tối thiểu là MEDIUM (ép điểm >= 35)
    if data.is_new_ip:
        risk_score = max(risk_score, 35)
        
    # 3. Nếu đã đăng nhập sai trước đó -> Cộng dồn thêm điểm rủi ro (Mỗi lần sai + 15 điểm)
    if data.fail_attempts > 0:
        risk_score = min(100, risk_score + (data.fail_attempts * 15))

    # Cập nhật lại cờ anomaly dựa trên điểm đã điều chỉnh
    is_anomaly = risk_score > 60

    # C. GENERATE REASONS (ENGLISH OUTPUT)
    if data.is_new_device:
        reasons.append("New device not recognized")

    if data.hour_of_day < 5 or data.hour_of_day > 23:
        reasons.append("Login at unusual hours")

    if data.fail_attempts > 0:
        reasons.append(f"{data.fail_attempts} recent failed login attempts")

    if data.is_new_ip:
        reasons.append("Unrecognized IP address")

    if not reasons and risk_score > 40:
        reasons.append("Suspicious behavior detected by AI or Hard Rules")

    if not reasons:
        reasons.append("Normal login behavior")

    # D. RESPONSE
    return {
        "risk_score": risk_score,
        "is_anomaly": is_anomaly,
        "risk_level": (
            "HIGH" if risk_score > 70
            else "MEDIUM" if risk_score > 30  # Chắc chắn sẽ lọt vào đây nếu có device mới
            else "LOW"
        ),
        "analysis_reasons": reasons
    }


# ==========================================================
# RUN SERVER
# ==========================================================
if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)