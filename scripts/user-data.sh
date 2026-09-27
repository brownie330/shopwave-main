#!/bin/bash
# Module 4 — EC2 first-boot script. Installs and starts the API under systemd.
# Set REPO_URL and (later) fetch DB settings from Secrets Manager instead of hard-coding them.
set -euo pipefail
REPO_URL="https://github.com/YOUR-ORG/shopwave.git"
dnf install -y nodejs git
mkdir -p /opt/shopwave && cd /opt/shopwave
git clone "$REPO_URL" . || git pull
cd api && npm ci --omit=dev
cat > /etc/systemd/system/shopwave-api.service <<'UNIT'
[Unit]
Description=ShopWave API
After=network-online.target
Wants=network-online.target
[Service]
WorkingDirectory=/opt/shopwave/api
EnvironmentFile=/etc/shopwave/api.env
ExecStart=/usr/bin/node server.js
Restart=always
RestartSec=3
User=ec2-user
[Install]
WantedBy=multi-user.target
UNIT
mkdir -p /etc/shopwave
[ -f /etc/shopwave/api.env ] || cat > /etc/shopwave/api.env <<'ENV'
PORT=8080
DB_HOST=CHANGE_ME.rds.amazonaws.com
DB_USER=app
DB_PASSWORD=CHANGE_ME
DB_NAME=shopwave
APP_VERSION=1.0.0
ENV
chown -R ec2-user:ec2-user /opt/shopwave
systemctl daemon-reload
systemctl enable --now shopwave-api
