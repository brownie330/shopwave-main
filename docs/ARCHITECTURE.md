# ShopWave — architecture (living document)

Update this file every module. Module 1 asks you to keep it current; Module 4 asks for the Well-Architected review at the end.

## Components
| Component | Runs as | Port | Talks to |
|---|---|---|---|
| web | nginx serving index.html, proxies /api | 80 | api |
| api | Node.js (Express) | 8080 | db |
| db | PostgreSQL 16 | 5432 | — |

## Contracts (never change without a version bump)
- `GET /health` → 200 `ok` — liveness
- `GET /ready` → 200 `ready` or 503 — readiness (checks the database)
- `GET /api/products`, `POST /api/orders {email, product_id}`, `GET /api/version`
- Environment: `PORT DB_HOST DB_PORT DB_USER DB_PASSWORD DB_NAME APP_VERSION`

## Where it runs, by module
| Module | web | api | db |
|---|---|---|---|
| 1–3 | your Mac | your Mac | your Mac (brew) |
| 4 | S3 + CloudFront | EC2 Auto Scaling group behind an ALB | RDS |
| 8 | container | container | container (local) / RDS |
| 9 | Deployment on EKS | Deployment on EKS | RDS |
