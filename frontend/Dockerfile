# استخدم صورة Python خفيفة
FROM python:3.11-slim

# ضبط مجلد العمل
WORKDIR /app

# نسخ ملفات المشروع
COPY . .

# تثبيت المتطلبات
RUN pip install --no-cache-dir -r requirements.txt

# فتح المنفذ
EXPOSE 8080

# تشغيل التطبيق
CMD ["python", "app.py"]
