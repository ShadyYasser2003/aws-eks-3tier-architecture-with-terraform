# استخدم صورة Python خفيفة
FROM python:3.11-slim

# إعداد متغيرات البيئة لتقليل التحذيرات وتحسين الأداء
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# تعيين مجلد العمل داخل الحاوية
WORKDIR /app

# نسخ ملفات المتطلبات أولاً (لبناء طبقة cache)
COPY requirements.txt .

# تثبيت المتطلبات
RUN pip install --no-cache-dir -r requirements.txt

# نسخ باقي ملفات التطبيق
COPY . .

# تعيين المنفذ الذي يستمع عليه Flask
EXPOSE 8088

# أمر التشغيل الافتراضي
CMD ["python", "app.py"]
