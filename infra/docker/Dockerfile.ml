# Placeholder Dockerfile for ML service
FROM python:3.11-slim
WORKDIR /app
COPY ../../ml /app/ml
CMD ["python", "-c", "print('ML service container placeholder')"]
