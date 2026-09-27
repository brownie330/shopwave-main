#!/usr/bin/env bash
# Module 3 — the four questions, against any ShopWave host. Usage: scripts/healthcheck.sh shop.example.com [port] [scheme]
set -u
HOST=${1:?host required}; PORT=${2:-443}; SCHEME=${3:-https}
echo "1. resolve:   $(dig +short "$HOST" | head -3 | tr '\n' ' ')"
echo "2. reach:     $(nc -vz -G 5 "$HOST" "$PORT" 2>&1 | tail -1)"
echo "4. health:    $(curl -s -o /dev/null -w '%{http_code}' "$SCHEME://$HOST:$PORT/health")"
echo "   ready:     $(curl -s -o /dev/null -w '%{http_code}' "$SCHEME://$HOST:$PORT/ready")"
echo "   products:  $(curl -s "$SCHEME://$HOST:$PORT/api/products" | head -c 120)"
echo "   timing:    $(curl -s -o /dev/null -w 'dns=%{time_namelookup}s connect=%{time_connect}s tls=%{time_appconnect}s ttfb=%{time_starttransfer}s' "$SCHEME://$HOST:$PORT/health")"
