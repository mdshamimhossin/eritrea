FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV PORT=8080

RUN apt-get update && apt-get install -y \
    ca-certificates \
    curl \
    unzip \
    python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN curl -fsSL \
    https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
    -o /tmp/xray.zip \
    && unzip /tmp/xray.zip xray -d /usr/local/bin/ \
    && chmod +x /usr/local/bin/xray \
    && rm -f /tmp/xray.zip

COPY start.py /app/start.py

EXPOSE 8080

CMD ["python3", "/app/start.py"]
