FROM python:3.11-slim AS builder
WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt --target /app/site-packages

COPY app.py .

FROM gcr.io/distroless/python3-debian12
WORKDIR /app

COPY --from=builder /app /app
ENV PYTHONPATH=/app/site-packages

USER nonroot
EXPOSE 5000

# 👇 السطر الصح
CMD ["/app/app.py"]
