# Credential Inventory

Track all credentials used by the production system. Update this file when credentials are
created, rotated, or revoked. Do not store the credential values here — only metadata.
Actual credential values live in GitHub Environment secrets.

**Rotation schedule**: 90 days for high-privilege credentials, 180 days for low-privilege.
**Last full audit**: [DATE]

---

## Credential Table

| Integration | Credential Name | Environment | Type | Privilege Level | Rotation Period | Last Rotated | Next Rotation | Owner |
|-------------|----------------|-------------|------|----------------|-----------------|--------------|---------------|-------|
| Stripe | `STRIPE_SECRET_KEY` (sk_live_...) | production | API key | Full API access | 90 days | [DATE] | [DATE] | [Name] |
| Stripe | `STRIPE_SECRET_KEY` (sk_test_...) | dev, preview | API key | Sandbox only | 180 days | [DATE] | [DATE] | [Name] |
| Stripe | `STRIPE_WEBHOOK_SECRET` (whsec_...) | production | Webhook secret | Webhook verification only | 90 days | [DATE] | [DATE] | [Name] |
| Stripe | `STRIPE_WEBHOOK_SECRET` (whsec_...) | dev, preview | Webhook secret | Sandbox webhook only | 180 days | [DATE] | [DATE] | [Name] |
| PostgreSQL | `DATABASE_URL` | production | Connection string | Full DB access | 90 days | [DATE] | [DATE] | [Name] |
| PostgreSQL | `DATABASE_URL` | dev | Connection string | Dev DB access | 180 days | [DATE] | [DATE] | [Name] |
| Neo4j | `NEO4J_URI` | production | Connection URI (includes password) | Full graph access | 90 days | [DATE] | [DATE] | [Name] |
| Neo4j | `NEO4J_URI` | dev | Connection URI | Dev graph access | 180 days | [DATE] | [DATE] | [Name] |
| Datadog | `DD_API_KEY` | production | API key | Metrics + logs submit | 180 days | [DATE] | [DATE] | [Name] |
| AWS | `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` | production | IAM access key | S3 backup write + read | 90 days | [DATE] | [DATE] | [Name] |
| Cloudflare R2 | `R2_ACCESS_KEY_ID` / `R2_SECRET_ACCESS_KEY` | production | Access key | R2 bucket write | 90 days | [DATE] | [DATE] | [Name] |
| GitHub | `GHCR_TOKEN` (deploy host) | production | PAT | GHCR pull only | 90 days | [DATE] | [DATE] | [Name] |
| Sentry | `SENTRY_DSN` | production | DSN | Error event submit | 180 days | [DATE] | [DATE] | [Name] |

---

## Rotation Procedure

For each credential rotation:

1. Generate the new credential value in the provider's console (Stripe Dashboard, AWS
   IAM, Neo4j Aura, etc.).
2. Update the GitHub Environment secret: `Settings → Environments → [env] → Environment
   secrets → [secret name] → Update`.
3. Redeploy the affected environment to pick up the new value:
   - For production: trigger the deploy workflow manually via GitHub Actions UI.
   - Verify health endpoint returns 200 after redeploy.
4. Revoke the old credential value in the provider's console.
5. Update the `Last Rotated` and `Next Rotation` dates in this table.
6. Commit: `ops: rotate [integration] credentials [YYYY-MM-DD]`

## Security incidents

If a credential is suspected to be compromised:

1. Immediately generate a new credential and update the GitHub Environment secret.
2. Redeploy all environments that use the credential.
3. Revoke the compromised credential in the provider's console immediately after
   confirming the new credential is in use.
4. Open a P1 incident issue and document the suspected compromise vector.
5. Review access logs in the provider console for unauthorized usage since the credential
   was last rotated.

---

## Notes

- `DATABASE_URL` for PostgreSQL on RDS includes the password in the connection string.
  Treat as a high-privilege credential.
- `NEO4J_URI` for Neo4j Aura includes the password in the URI. Treat as a high-privilege
  credential.
- The Stripe live key (`sk_live_...`) is the highest-privilege external credential.
  It has access to all payment operations. The application startup guard
  (`c-p-credential-isolation`) prevents it from running in non-production environments.
