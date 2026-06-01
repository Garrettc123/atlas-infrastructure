# 🔐 Required GitHub Secrets — ATLAS CI/CD

Go to: **https://github.com/Garrettc123/atlas-infrastructure/settings/secrets/actions**

Add each secret below to activate the full pipeline.

## Required for Deployment

| Secret | Where to Get It | Required For |
|--------|----------------|-------------|
| `RAILWAY_TOKEN` | railway.app → Account → Tokens | Deploy to Railway |
| `GARCAR_PAT` | github.com → Settings → Developer Settings → PAT (classic) | Cross-repo access |
| `VERCEL_TOKEN` | vercel.com → Settings → Tokens | Deploy dashboard |
| `VERCEL_ORG_ID` | vercel.com → Settings → General | Deploy dashboard |
| `VERCEL_PROJECT_ID` | vercel.com → Project → Settings | Deploy dashboard |

## Required for Revenue Sync

| Secret | Where to Get It | Required For |
|--------|----------------|-------------|
| `STRIPE_SECRET_KEY` | dashboard.stripe.com → Developers → API Keys | Revenue snapshot |

## Required for Health Monitor

| Secret | Value | Required For |
|--------|-------|-------------|
| `ATLAS_AGENTS_URL` | Your Railway URL for atlas-agents | Health checks |
| `ATLAS_ORCHESTRATION_URL` | Your Railway URL for atlas-orchestration | Health checks |
| `ATLAS_INTEGRATIONS_URL` | Your Railway URL for atlas-integrations | Health checks |
| `ATLAS_DASHBOARD_URL` | Your Vercel URL for atlas-dashboard | Health checks |

## How to Add Secrets

```
1. Go to https://github.com/Garrettc123/atlas-infrastructure/settings/secrets/actions
2. Click "New repository secret"
3. Paste name and value
4. Click "Add secret"
```

## After Secrets Are Set

- Push any commit to `main` → triggers CI + Deploy automatically
- Every 15 min → health monitor runs
- Every day 9:14 AM CDT → revenue snapshot runs
- Push to `dev` → auto-PR created to main

---
*Garcar Enterprise — atlas-infrastructure — June 2026*
