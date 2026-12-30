import os
from flask import Flask, jsonify
from prometheus_client import Counter, generate_latest

app = Flask(__name__)
REQUEST_COUNT = Counter("app_requests_total", "Total de requests atendidos por la API", ["endpoint"])

@app.route("/")
def index():
    REQUEST_COUNT.labels(endpoint="/").inc()
    return jsonify({"servicio": "api-devops-pf", "estado": "ok", "version": os.getenv("APP_VERSION", "1.0.0")})

@app.route("/health")
def health():
    return jsonify({"status": "healthy"}), 200

@app.route("/metrics")
def metrics():
    return generate_latest(), 200, {"Content-Type": "text/plain; version=0.0.4; charset=utf-8"}

if __name__ == "__main__":
    host = os.getenv("HOST", "0.0.0.0")  # nosec B104
    app.run(host=host, port=int(os.getenv("PORT", 5000)))
