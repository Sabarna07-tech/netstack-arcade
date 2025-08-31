#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "$here/.."
echo "[*] Bringing up POP-1..."
docker compose -f compose/pop1/docker-compose.yml up -d
echo "[*] Waiting 5s..."
sleep 5
echo "[*] DNS test:"
dig @127.0.0.1 -p 5300 app.example.com +short || true
echo "[*] HTTP test:"
curl -sI http://localhost:8080/ | head -n 5 || true
echo "[*] Done → http://localhost:8080/  | Envoy admin → http://localhost:9901/"
