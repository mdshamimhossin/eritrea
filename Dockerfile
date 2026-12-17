
FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV PORT=8080

# Install required packages
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Create application directory
WORKDIR /app

# Download and install Xray
RUN curl -fL --retry 5 --retry-delay 2 \
    https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip \
    -o /tmp/xray.zip \
    && unzip -o /tmp/xray.zip xray -d /usr/local/bin/ \
    && chmod 755 /usr/local/bin/xray \
    && rm -f /tmp/xray.zip \
    && /usr/local/bin/xray version

# Copy configuration and startup script
COPY config.json /app/config.json
COPY start.sh /app/start.sh

# Fix Windows line endings and permissions
RUN sed -i 's/\r$//' /app/start.sh \
    && chmod 755 /app/start.sh

# Cloud Run port
EXPOSE 8080

# Start Xray
CMD ["/bin/sh", "/app/start.sh"]
