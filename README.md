# ATLAS Infrastructure 🌐

> **Docker · Railway · GitHub Actions CI/CD**  
> Garcar Enterprise — ATLAS Platform

[![Deploy](https://github.com/Garrettc123/atlas-infrastructure/actions/workflows/deploy.yml/badge.svg)](https://github.com/Garrettc123/atlas-infrastructure/actions/workflows/deploy.yml)

## Services

| Service | Platform | URL |
|---------|----------|-----|
| Agents API | Railway | atlas-agents.railway.app |
| Orchestration | Railway | atlas-orchestration.railway.app |
| Dashboard | Vercel | atlas-dashboard.vercel.app |
| PostgreSQL | Railway | (internal) |
| Redis | Railway | (internal) |

## Local Development

```bash
cp .env.example .env
docker-compose up -d
```

Services will be available at:
- PostgreSQL: `localhost:5432`
- Redis: `localhost:6379`

## Deploy

Push to `main` to trigger automatic Railway deployment.

```bash
git push origin main
```

The GitHub Actions pipeline will:
1. Lint all services
2. Run unit tests
3. Security scan
4. Deploy to Railway (production)

## Secrets Required

Add to GitHub repo Settings > Secrets > Actions:

```
RAILWAY_TOKEN
ANTHROPIC_API_KEY
TWILIO_ACCOUNT_SID
TWILIO_AUTH_TOKEN
TWILIO_PHONE_NUMBER
STRIPE_SECRET_KEY
```
