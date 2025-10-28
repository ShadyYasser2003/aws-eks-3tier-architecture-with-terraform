from flask import Flask, render_template, request, redirect, url_for, jsonify
import requests
import os

app = Flask(__name__)

# Backend runs locally by default (on port 8088)
BACKEND_HOST = os.getenv('BACKEND_HOST', 'localhost:8088')
BACKEND_URL = f"http://{BACKEND_HOST}/api"

# ---------------- ROUTES ---------------- #

# 1️⃣ الصفحة الرئيسية
@app.route('/')
def index():
    try:
        response = requests.get(f"{BACKEND_URL}/results")
        if response.status_code == 200:
            results = response.json()
        else:
            results = {"dog": 0, "cat": 0}
    except requests.exceptions.RequestException:
        results = {"dog": 0, "cat": 0}
    
    return render_template("index.html", results=results)


# 2️⃣ صفحة التصويت
@app.route('/vote', methods=['GET', 'POST'])
def vote():
    if request.method == 'POST':
        animal = request.form.get('animal')
        if animal:
            try:
                requests.post(
                    f"{BACKEND_URL}/vote",      
                    json={"animal": animal},
                    headers={'Content-Type': 'application/json'}
                )
            except requests.exceptions.RequestException:
                pass
        return redirect(url_for('index'))
    
    # في حالة الدخول بالـ GET نعرض فورم بسيط
    return render_template("vote.html")


# 3️⃣ صفحة النتائج (مستقلة)
@app.route('/results', methods=['GET'])
def results_page():
    try:
        response = requests.get(f"{BACKEND_URL}/results")
        if response.status_code == 200:
            results = response.json()
        else:
            results = {"dog": 0, "cat": 0}
    except requests.exceptions.RequestException:
        results = {"dog": 0, "cat": 0}
    
    return render_template("results.html", results=results)


# 🩺 Route خاص بالصحة (للمراقبة / ingress healthcheck)
@app.route('/health', methods=['GET'])
def health():
    try:
        response = requests.get(f"{BACKEND_URL}/health")
        if response.status_code == 200:
            return jsonify({"status": "healthy", "message": "Application is running normally"}), 200
        else:
            return jsonify({"status": "unhealthy", "message": "Backend service not responding properly"}), 503
    except requests.exceptions.RequestException:
        return jsonify({"status": "unhealthy", "message": "Cannot connect to backend service"}), 503


# ---------------------------------------- #
if __name__ == '__main__':
    app.run(host="0.0.0.0", port=8080)
