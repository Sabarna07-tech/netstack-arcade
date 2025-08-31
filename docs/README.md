# NetStack Arcade — Milestone A (POP-1)

Components:

- FRR (OSPF) edge/core on 10.10.0.0/24
- Envoy (L7) → NGINX cache → Caddy app
- CoreDNS (app.example.com → Envoy)
- Prometheus scraping Envoy

## Run

./scripts/bringup_pop1.sh

## Verify

dig @127.0.0.1 -p 5300 app.example.com +short # → 172.20.0.3
curl -sI http://localhost:8080/ | grep -i X-Cache-Status # MISS then HIT
open http://localhost:9901/ # or xdg-open
