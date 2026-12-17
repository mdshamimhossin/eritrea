
#!/bin/sh
set -e

PORT="${PORT:-8080}"

echo "Starting Xray VLESS XHTTP"
echo "Listening port: ${PORT}"

sed "s/\"port\": 8080/\"port\": ${PORT}/" \
    /app/config.json > /tmp/config.json

exec /usr/local/bin/xray run -c /tmp/config.json
