from flask import Flask, jsonify, request
import os
import redis
import psycopg2

app = Flask(__name__)

redis_client = redis.Redis(
    host=os.getenv("REDIS_HOST", "redis"),
    port=6379,
    decode_responses=True
)

def get_db():
    return psycopg2.connect(
        host=os.getenv("DB_HOST", "postgres"),
        database=os.getenv("DB_NAME", "appdb"),
        user=os.getenv("DB_USER", "appuser"),
        password=os.getenv("DB_PASSWORD", "apppassword")
    )

@app.route("/healthz")
def health():
    return jsonify({"status": "healthy"}), 200

@app.route("/readyz")
def ready():
    try:
        redis_client.ping()
        conn = get_db()
        conn.close()
        return jsonify({"status": "ready"}), 200
    except Exception as error:
        return jsonify({"status": "not ready", "error": str(error)}), 503

@app.route("/metrics")
def metrics():
    return "api_up 1\n", 200, {"Content-Type": "text/plain"}

@app.route("/jobs", methods=["POST"])
def create_job():
    job = request.get_json(silent=True) or {}
    redis_client.lpush("jobs", str(job))
    return jsonify({"message": "Job queued"}), 202

@app.route("/")
def home():
    return jsonify({"application": "Cloud Platform API", "status": "running"})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080)
