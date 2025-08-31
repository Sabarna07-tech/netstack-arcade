#!/usr/bin/env bash
DEV=${1:-eth0}; RATE=${2:-5mbit}; BURST=${3:-32k}; LAT=${4:-400ms}
set -e
sudo tc qdisc del dev "$DEV" root 2>/dev/null || true
sudo tc qdisc add dev "$DEV" root handle 1: fq_codel
sudo tc qdisc add dev "$DEV" parent 1:1 handle 10: tbf rate "$RATE" burst "$BURST" latency "$LAT"
echo "Applied fq_codel + tbf on $DEV ($RATE, burst=$BURST, lat=$LAT)"
