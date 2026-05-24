# Environment Profile

Fill in this file for your specific deployment. Reference these values in playbooks
rather than typing them each time. Store a copy in your password manager — this file
contains **names and URLs only**, never secrets or credentials.

---

## Identity

| Variable | Your Value | Notes |
|---|---|---|
| `APP_NAME` | `my-saas` | Base name, no environment suffix |
| `ORG_NAME` | `myorg` | GitHub org or username |
| `PROD_BRANCH` | `main` | Branch that deploys to production |
| `REPO` | `myorg/my-saas` | GitHub `owner/repo` |
| `TECH_EMAIL` | | Operator email for alerts and vendor accounts |

---

## Production URLs

| Variable | Your Value | Notes |
|---|---|---|
| `PROD_URL` | `https://app.example.com` | Public frontend URL |
| `API_URL` | `https://api.example.com` | Backend API base URL |
| `HEALTH_URL` | `https://api.example.com/health/ready` | Readiness endpoint |
| `LIVE_URL` | `https://api.example.com/health/live` | Liveness endpoint |
| `STATUS_PAGE_URL` | | Public status page (if any) |

---

## Hosting

| Variable | Your Value | Notes |
|---|---|---|
| `PROD_APP` | `my-saas-production` | Fly.io app name or ECS service name |
| `PREVIEW_APP` | `my-saas-preview` | Preview environment app name |
| `PROD_REGION` | `iad` | Primary deployment region |
| `DNS_ZONE` | `example.com` | Cloudflare zone name |

---

## Database

| Variable | Your Value | Notes |
|---|---|---|
| `PG_HOST` | | Production PostgreSQL host (no credentials) |
| `PG_DBNAME` | `myapp_prod` | Production database name |
| `NEO4J_HOST` | | Neo4j Aura instance hostname |
| `NEO4J_DBNAME` | `neo4j` | Neo4j database name |

---

## Object Storage

| Variable | Your Value | Notes |
|---|---|---|
| `BACKUP_BUCKET` | `my-saas-backups` | Primary S3 bucket name |
| `BACKUP_BUCKET_REGION` | `us-east-1` | Primary bucket region |
| `BACKUP_BUCKET_DR` | `my-saas-backups-dr` | Secondary (cross-region) bucket |
| `R2_BUCKET` | `my-saas-backups-r2` | Cloudflare R2 bucket name |
| `R2_ENDPOINT` | | R2 S3-compatible endpoint URL |

---

## Monitoring

| Variable | Your Value | Notes |
|---|---|---|
| `DD_SITE` | `datadoghq.com` | Datadog region (datadoghq.com or datadoghq.eu) |
| `DD_DASHBOARD` | | Datadog main dashboard URL |
| `DD_SERVICE` | `my-saas-api` | Datadog service name (matches structlog `service`) |
| `SENTRY_PROJECT` | `my-saas` | Sentry project slug |
| `SENTRY_ORG` | `myorg` | Sentry organization slug |
| `ALERTS_CHANNEL` | `#ops-alerts` | Slack channel for all operational alerts |
| `SYNTHETICS_CHECK` | | Datadog Synthetics check name for primary uptime |

---

## CI/CD

| Variable | Your Value | Notes |
|---|---|---|
| `ACTIONS_URL` | `https://github.com/myorg/my-saas/actions` | GitHub Actions URL |
| `BACKUP_WORKFLOW` | `backup.yml` | Backup workflow filename |
| `DEPLOY_WORKFLOW` | `deploy.yml` | Production deploy workflow filename |
| `PROD_ENVIRONMENT` | `production` | GitHub Environment name for production |
| `PREVIEW_ENVIRONMENT` | `preview` | GitHub Environment name for preview |

---

## Third-party Integrations

| Variable | Your Value | Notes |
|---|---|---|
| `STRIPE_DASHBOARD` | `https://dashboard.stripe.com` | Stripe dashboard URL |
| `STRIPE_MODE` | `live` | `live` or `test` |
| `CLOUDFLARE_ACCOUNT` | | Cloudflare account ID (not API key) |

---

## Vendor Support Escalation Paths

| Vendor | Support URL | Account ID or Plan | Notes |
|---|---|---|---|
| AWS | https://console.aws.amazon.com/support/ | | Include account ID when contacting |
| Fly.io | https://fly.io/docs/support/ | | Community or paid plan |
| Cloudflare | https://support.cloudflare.com/ | | Free, Pro, or Business |
| Datadog | https://help.datadoghq.com/ | | Support ticket URL |
| Sentry | https://sentry.io/support/ | | |
| Stripe | https://support.stripe.com/ | | |
| Neo4j Aura | https://support.neo4j.com/ | | |
| Neon / RDS | | | Postgres managed service support path |

---

## RPO and RTO Targets

| Data Store | RPO | RTO | Notes |
|---|---|---|---|
| PostgreSQL (paid transactions) | 1 hour | 4 hours | PITR enabled |
| PostgreSQL (non-payment data) | 24 hours | 8 hours | Daily backup sufficient |
| Neo4j (graph data) | 24 hours | 8 hours | Daily backup |
| Object storage (S3/R2) | N/A | 1 hour | Versioning + CRR |

---

## Incident Communication

| Severity | Customer Notification | Threshold |
|---|---|---|
| P1 (service down) | Required within 30 min | Any confirmed outage |
| P2 (degraded) | Required if >15 min | Confirmed degradation affecting paying customers |
| P3 (internal only) | None | Non-customer-facing failures |

Status page update cadence: every 30 minutes during active P1/P2 incident.

---

## Contacts (Non-Sensitive)

| Role | Name / Handle | Notes |
|---|---|---|
| Operator / Owner | | Primary on-call |
| Backup contact | | Trusted technical contact for emergencies |
| Legal / compliance | | For data breach decisions |

---

## How to Use This File in Playbooks

Commands in playbooks that reference `BACKUP_BUCKET`, `PROD_APP`, `API_URL`, and
similar names assume you have exported these as shell variables before running the
command:

```bash
# source this block at the start of any manual runbook session
export APP_NAME="my-saas"
export PROD_APP="my-saas-production"
export BACKUP_BUCKET="my-saas-backups"
export API_URL="https://api.example.com"
export HEALTH_URL="${API_URL}/health/ready"
# ... add remaining variables from this file
```

Or add these exports to a local `.env.ops` file (never committed to git) and source
it: `source .env.ops`.
