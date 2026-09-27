# ShopWave — runbook

## Is it up?
scripts/healthcheck.sh <host> [port] [scheme]

## Common failures
| Symptom | Likely cause | Check |
|---|---|---|
| /ready returns 503 | API cannot reach the database | DB_HOST, security group db-sg, RDS status |
| storefront loads, products empty | migrate/seed not run | psql -f db/migrate.sql; db/seed.sql |
| connection timed out | firewall / security group | Module 3, question 2 |
| connection refused | API not running or wrong port | systemctl status shopwave-api / kubectl get endpoints |
