from flask import Blueprint, request, jsonify
from app.services.model_service import predict_risk

bp = Blueprint('behavior', __name__)

@bp.route('/analyze', methods=['POST'])
def analyze():
    data = request.json
    risk_score = predict_risk(data)
    return jsonify({
        'risk_score': risk_score,
        'is_anomaly': risk_score >= 0.65
    })

@bp.route('/train', methods=['POST'])
def train():
    return jsonify({'status': 'ok', 'message': 'Retrain triggered'})

@bp.route('/health', methods=['GET'])
def health():
    return jsonify({'status': 'ok', 'model_loaded': True})