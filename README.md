# Solo SaaS Operations Pattern Library

A Christopher Alexander–style pattern library for operating a solo-developer SaaS on a
**FastAPI / Astro / PostgreSQL / Neo4j / GitHub Actions** stack with AI-assisted operations.

---

## What this is

This runbook is a structured knowledge base — not a tutorial and not a generic checklist.
It documents 21 operational patterns, each answering: *what recurring problem does this
solve, why does this solution work, and exactly how do I apply it to this stack?*

Patterns are organized by layer (Infrastructure → CI/CD → Reliability → Observability →
Incident Response → Integration), with a grammar that shows how they combine into complete
operational sequences. Six end-to-end playbooks apply those sequences to the scenarios
most likely to wake you up at 2am.

**New to the library?** Open `dita/patterns/overview/c-start-here.dita` first. It routes
you to the right patterns for your operator profile and points you to the correct playbook
for whatever is happening right now.

---

## Contents

```
dita/
├── maps/
│   └── runbook.ditamap          # Root map — 64 topics
├── patterns/
│   ├── overview/                # Start Here, Operator Profiles, Minimum Viable
│   │                            #   Operations, Library Overview, Governing Principles
│   ├── infrastructure/          # 5 patterns: Managed Service First, Container-First,
│   │                            #   Infrastructure as Code, Secrets Per Environment,
│   │                            #   Cost Guardrails
│   ├── cicd/                    # 4 patterns: Branch Per Environment, Zero-Touch
│   │                            #   Deployment, Preview Environment Gate, Idempotent
│   │                            #   Migration
│   ├── reliability/             # 3 patterns: Health-Check-Driven Recovery, Automated
│   │                            #   Backup Sentinel, Three-Two-One Backup
│   ├── observability/           # 3 patterns: Single-Channel Alert Aggregation, External
│   │                            #   Monitoring Anchor, Structured Log Correlation
│   ├── incident/                # 3 patterns: AI-Assisted Triage, Structured Incident
│   │                            #   Response, Post-Incident Runbook Update
│   └── integration/             # 3 patterns: Payment API Idempotency, Webhook Signature
│                                #   Verification, Credential Isolation
├── grammar/
│   ├── c-grammar-overview.dita  # Layer dependency model
│   ├── c-grammar-layers.dita    # What each layer establishes
│   ├── c-grammar-sequences.dita # 5 named sequences (New SaaS Setup, Incident
│   │                            #   Response, Disaster Recovery, etc.)
│   └── r-grammar-reference.dita # Full dependency table for all 21 patterns
├── playbook/
│   ├── t-pb-initial-stack-setup.dita      # Build the full stack from scratch
│   ├── t-pb-production-deployment.dita    # Routine deploy + rollback
│   ├── t-pb-incident-response.dita        # Alert → triage → mitigate → resolve
│   ├── t-pb-backup-restore.dita           # Restore drill and disaster recovery
│   ├── t-pb-integration-onboarding.dita   # Add a third-party API integration
│   └── t-pb-security-governance.dita      # Quarterly access review + breach response
├── reference/
│   ├── r-production-readiness-checklist.dita  # Go/no-go gate before first paid customer
│   ├── r-routine-operations-calendar.dita     # Weekly/monthly/quarterly/annual tasks
│   └── r-rpo-rto-table.dita                   # RPO/RTO targets + PITR + immutability
├── lifecycle/
│   ├── c-solution-lifecycle.dita  # 5 stages: Setup → Mature Operations
│   └── c-pattern-lifecycle.dita   # 5 stages: Identified → Retired
├── troubleshooting/
│   ├── ts-deployment-failures.dita             # CI/CD pipeline failures (5 conditions)
│   ├── ts-database-issues.dita                 # PostgreSQL + Neo4j failures (5 conditions)
│   ├── ts-monitoring-gaps.dita                 # Alert fatigue, blind spots (4 conditions)
│   ├── ts-dns-domain-failure.dita              # DNS, SSL, and Cloudflare failures
│   ├── ts-email-deliverability.dita            # Transactional email and DKIM/SPF issues
│   ├── ts-third-party-api-failure.dita         # OAuth, rate limits, quota, provider outage
│   └── ts-customer-incident-communication.dita # Status page, customer notices, templates
└── glossary/                        # 15 glossentry topics

diagrams/
├── source/    # 26 Mermaid source files (.mmds) — one per pattern + grammar/lifecycle
└── png/       # 26 rendered PNGs (generated from source/)

runbook/
├── environment-profile.md      # Fill this in first — canonical names, URLs, bucket names
├── triage-prompt-template.md   # Fill this during incident triage; submit to AI assistant
├── credential-inventory.md     # Track all credentials, rotation schedule, last rotated
└── restore-drill-log.md        # Record every restore drill result here

scripts/
├── validate-links.py    # Check all DITA cross-reference hrefs resolve
└── validate-snippets.sh # Extract and shellcheck shell snippets from DITA codeblocks

Makefile                 # validate-docs, render-html, render-pdf, render-diagrams

.github/
├── ISSUE_TEMPLATE/
│   └── incident.md             # GitHub issue template for incident tracking
└── workflows/
    └── validate-docs.yml       # CI: XML validation, link check, snippet lint, diagram parity
```

---

## Pattern layers and dependency order

```
Layer 1: Infrastructure  →  Layer 2: CI/CD  →  Layer 3: Reliability
                        ↘                   ↗
                         Layer 4: Observability  →  Layer 5: Incident Response
                        ↘
                         Layer 6: Integration
```

Patterns within a layer depend on patterns in the layers above. Apply Layer 1 patterns
before Layer 2, Layer 2 before Layer 3, and so on. The grammar reference table
(`r-grammar-reference.dita`) lists the specific prerequisites for each pattern.

---

## Stack baseline

| Component | Technology |
|---|---|
| Backend API | FastAPI (Python 3.12), structlog, pydantic-settings, Alembic |
| Frontend | Astro (static site) |
| Primary database | PostgreSQL 16 (managed: RDS or Neon) |
| Graph database | Neo4j 5 (managed: Neo4j Aura) |
| CI/CD | GitHub Actions |
| Container runtime | Docker (multi-stage build), Docker Compose (local) |
| Hosting | Fly.io or AWS (ECS / App Runner) |
| CDN / DNS | Cloudflare |
| Monitoring | Datadog (metrics + logs + Synthetics), Sentry |
| Payments | Stripe |
| Object storage / backup | AWS S3 + Cloudflare R2 |

---

## Quick-start sequences

**New to this library** — open `dita/patterns/overview/c-start-here.dita`.

**New product from scratch** — follow the New SaaS Setup sequence in
`c-grammar-sequences.dita` (15 patterns, 3–5 days):
Managed Service First → Container-First → IaC → Secrets → Branch Per Env →
Idempotent Migration → Health Check → Zero-Touch Deploy → 3-2-1 Backup →
Backup Sentinel → External Monitor → Alert Aggregation → Structured Logs →
AI Triage → Structured Incident Response.

**Before first paying customer** — complete the Production Readiness Checklist
(`r-production-readiness-checklist.dita`) and fill in `runbook/environment-profile.md`.

**Production alert received** — open `t-pb-incident-response.dita`.

**Restore from backup** — open `t-pb-backup-restore.dita`. Record results in
`runbook/restore-drill-log.md`.

**Adding a payment integration** — open `t-pb-integration-onboarding.dita`.

**Quarterly security review** — open `t-pb-security-governance.dita`.

---

## Validation and build

```bash
# Run all validation checks (requires xmllint, python3, shellcheck)
make validate-docs

# Individual checks
make validate-xml       # DITA XML well-formedness
make validate-links     # Cross-reference href resolution
make validate-snippets  # Shell snippet linting
make validate-diagrams  # Source/PNG parity

# Rendering (requires DITA-OT 4.x)
make render-html
make render-pdf

# Regenerate all diagrams (requires @mermaid-js/mermaid-cli)
make render-diagrams
```

CI runs all validation checks automatically on every push and pull request
(`.github/workflows/validate-docs.yml`).

---

## Key operational files

| File | When to use |
|---|---|
| `runbook/environment-profile.md` | Fill in first — all playbook variables derive from here |
| `runbook/triage-prompt-template.md` | During active incident — fill and submit to AI assistant |
| `runbook/credential-inventory.md` | Credential rotation schedule and audit |
| `runbook/restore-drill-log.md` | Record every restore drill result |
| `.github/ISSUE_TEMPLATE/incident.md` | Open a GitHub issue for every P1/P2 incident |

---

## Design background

See [`design/solo_saas_operations_runbook_research_plan.md`](design/solo_saas_operations_runbook_research_plan.md)
for the research plan and requirements that produced this library.

Pattern structure follows Christopher Alexander's context / forces / solution formulation
(*A Pattern Language*, 1977). Information types follow Robert E. Horne's taxonomy
(principle, process, fact, concept, procedure), implemented as DITA `outputclass` variants
on standard OASIS 1.3 topic types — no DITA specializations.
