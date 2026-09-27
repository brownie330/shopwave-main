#!/usr/bin/env bash
# Module 2 — one script that gets a fresh Mac ready and the shop running without Docker.
set -euo pipefail

echo "==> Checking tools"
for t in brew git node psql; do command -v "$t" >/dev/null || { echo "missing: $t (see docs/SETUP.md)"; exit 1; }; done

echo "==> Starting PostgreSQL"
brew services start postgresql@16 >/dev/null
createuser -s shopwave 2>/dev/null || true
psql -U shopwave -d postgres -tc "SELECT 1 FROM pg_database WHERE datname='shopwave'" | grep -q 1 || createdb -U shopwave shopwave
psql -U shopwave -d shopwave -f db/migrate.sql -q
psql -U shopwave -d shopwave -f db/seed.sql -q

echo "==> Installing API dependencies"
(cd api && npm ci --silent)
[ -f api/.env ] || cp api/.env.example api/.env

echo "==> Done. Start the API with:  cd api && node --env-file=.env server.js"
echo "    Then open web/index.html via:  npx serve web  (or use docker compose up)"
