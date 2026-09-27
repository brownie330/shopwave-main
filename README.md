# ShopWave

The one application every module of the DevOps course deploys, breaks and fixes. A small online shop: a static storefront (`web/`), a Node.js API (`api/`) and PostgreSQL (`db/`).

## Run it in one command
    make up          # Docker: http://localhost:3000
or, without Docker:
    scripts/setup-local.sh
    cd api && node --env-file=.env server.js

## Layout
    api/        the API (server.js, Dockerfile, .env.example)
    web/        storefront + nginx config + Dockerfile
    db/         migrate.sql (schema) and seed.sql (sample data)
    scripts/    setup-local.sh · migrate.sh · healthcheck.sh · user-data.sh (EC2)
    .github/    CI workflow (Module 6)
    docs/       ARCHITECTURE.md · RUNBOOK.md · network.md
    infra/      Terraform (Module 4, Lab 7)
    k8s/        Kubernetes manifests and Helm chart (Module 9)

## Contracts
`GET /health` · `GET /ready` · `GET /api/products` · `POST /api/orders` · `GET /api/version`
Env: `PORT DB_HOST DB_PORT DB_USER DB_PASSWORD DB_NAME APP_VERSION`

See docs/ARCHITECTURE.md for where each piece runs in each module.
