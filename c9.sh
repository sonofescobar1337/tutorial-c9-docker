#!/bin/bash
RAND=$(shuf -i 1000-9999 -n 1)
PORT=$((5000 + (RANDOM % 1000))) # random port 5000–5999

mkdir -p "cloud9-instance-$RAND/workspace"

cat > "cloud9-instance-$RAND/docker-compose.yml" <<EOF
version: "3.8"
services:
  cloud9:
    image: linuxserver/cloud9
    container_name: cloud9-$RAND
    environment:
      - PUID=1000
      - PGID=1000
      - TZ=Asia/Jakarta
      - USERNAME=satria
      - PASSWORD=satria
    volumes:
      - ./workspace:/code
    ports:
      - "${PORT}:8000"
    restart: unless-stopped
EOF

cd "cloud9-instance-$RAND"
docker compose up -d

echo ""
echo "✅ Cloud9 instance launched!"
echo "→ Container: cloud9-$RAND"
echo "→ Folder:    $(pwd)/workspace"
echo "→ Port:      ${PORT}"
echo "→ URL:       http://localhost:${PORT}"
