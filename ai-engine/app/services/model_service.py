import joblib
import numpy as np
import os

MODEL_PATH  = os.path.join(os.path.dirname(__file__), '../../models/isolation_forest.pkl')
SCALER_PATH = os.path.join(os.path.dirname(__file__), '../../models/scaler.pkl')

model  = None
scaler = None

def load_model():
    global model, scaler
    if os.path.exists(MODEL_PATH) and os.path.exists(SCALER_PATH):
        model  = joblib.load(MODEL_PATH)
        scaler = joblib.load(SCALER_PATH)
        print("✓ Model loaded successfully")
    else:
        print("⚠ Model not found — using fallback risk_score = 0.1")
        print("  Run training/train.py to generate model")

def predict_risk(data: dict) -> float:
    if model is None:
        return 0.1  # fallback khi chưa train

    features = [[
        data.get('hour_of_day', 12),
        data.get('day_of_week', 1),
        data.get('geo_distance_km', 5.0),
        data.get('is_new_device', 0),
        data.get('is_new_ip', 0),
        data.get('login_freq_7d', 5.0),
        data.get('time_since_last', 24.0),
        data.get('fail_attempts', 0),
    ]]
    scaled = scaler.transform(features)
    raw    = model.score_samples(scaled)[0]
    risk   = float(np.clip(1 - (raw + 0.5), 0.0, 1.0))
    return round(risk, 3)

# Tự load khi import
load_model()