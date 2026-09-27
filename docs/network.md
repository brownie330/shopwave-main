# Where ShopWave lives on AWS (Module 3)

VPC `lab-vpc` 10.20.0.0/16, region eu-west-1, two AZs.

| Tier | Subnets | Route to internet | Holds |
|---|---|---|---|
| public | 10.20.0.0/20, 10.20.16.0/20 | 0.0.0.0/0 → IGW | ALB, NAT Gateways |
| private app | 10.20.32.0/20, 10.20.48.0/20 | 0.0.0.0/0 → NAT | API instances / EKS nodes |
| private data | 10.20.64.0/20, 10.20.80.0/20 | none | RDS |

Security groups: `alb-sg` (443, 80 from anywhere) → `app-sg` (8080 from alb-sg) → `db-sg` (5432 from app-sg).
DNS: `shop.example.com` → alias → ALB; `www.shop.example.com` → alias → CloudFront.
