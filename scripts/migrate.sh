#!/usr/bin/env bash
# Apply db/migrate.sql to whatever database the environment points at (local, RDS…).
set -euo pipefail
cd "$(dirname "$0")/.."
[ -f .env ] && set -a && . ./.env && set +a
: "${DB_HOST:=localhost}" "${DB_PORT:=5432}" "${DB_NAME:=shopwave}" "${DB_USER:=shopwave}" "${DB_PASSWORD:=shopwave}"
PGPASSWORD="$DB_PASSWORD" psql -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" -v ON_ERROR_STOP=1 -f db/migrate.sql
echo "Migrations applied to $DB_HOST/$DB_NAME"
