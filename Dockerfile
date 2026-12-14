FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app ./app
ENV PORT=8080
# Cloud Run sends traffic to $PORT
CMD exec gunicorn --bind :$PORT --workers 1 --threads 4 app.main:app
