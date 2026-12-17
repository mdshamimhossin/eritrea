import json
import os
import subprocess
import sys
import uuid

port = int(os.environ.get("PORT", "8080"))
client_id = os.environ.get("UUID", "")

if not client_id:
    client_id = str(uuid.uuid4())

path = os.environ.get("XHTTP_PATH", "/xhttp")

if not path.startswith("/"):
    path = "/" + path

config = {
    "log": {
        "loglevel": "warning"
    },
    "inbounds": [
        {
            "listen": "0.0.0.0",
            "port": port,
            "protocol": "vless",
            "settings": {
                "clients": [
                    {
                        "id": client_id,
                        "email": "cloudrun-user"
                    }
                ],
                "decryption": "none"
            },
            "streamSettings": {
                "network": "xhttp",
                "security": "none",
                "xhttpSettings": {
                    "path": path,
                    "mode": "auto"
                }
            }
        }
    ],
    "outbounds": [
        {
            "protocol": "freedom",
            "tag": "direct"
        },
        {
            "protocol": "blackhole",
            "tag": "blocked"
        }
    ]
}

with open("/tmp/config.json", "w") as f:
    json.dump(config, f, indent=2)

print("Starting Xray...")
print("Port:", port)
print("XHTTP path:", path)
print("Client UUID:", client_id, flush=True)

subprocess.run(
    ["/usr/local/bin/xray", "run", "-c", "/tmp/config.json"],
    check=True
)
