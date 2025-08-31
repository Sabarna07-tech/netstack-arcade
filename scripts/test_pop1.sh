#!/usr/bin/env bash
set -e
echo "[1/3] Expect MISS"
curl -sI http://localhost:8080/ | grep -i 'X-Cache-Status' || true
echo "[2/3] Expect HIT"
curl -sI http://localhost:8080/ | grep -i 'X-Cache-Status' || true
echo "[3/3] Envoy rq total:"
curl -s http://localhost:9901/stats?filter=http.ingress_http.downstream_rq_total | head -n 3 || true
    