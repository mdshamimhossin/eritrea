
#!/bin/sh
set -eu

PORT="${PORT:-8080}"

echo "Starting Xray..."
echo "PORT=${PORT}"

sed "s/\"port\": 8080/\"port\": ${PORT}/" \
    /app/config.json > /tmp/config.json

echo "Validating Xray configuration..."

 /usr/local/bin/xray run -test -c /tmp/config.json

echo "Configuration valid."
echo "Starting Xray listener..."

exec /usr/local/bin/xray run -c /tmp/config.json
