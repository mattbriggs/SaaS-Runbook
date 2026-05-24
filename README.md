# Solo SaaS Operations Pattern Library

A Christopher Alexander–style pattern library for operating a solo-developer SaaS on a
**FastAPI / Astro / PostgreSQL / Neo4j / GitHub Actions** stack with AI-assisted operations.

---

## What this is

This runbook is a structured knowledge base — not a tutorial and not a generic checklist.
It documents 20 operational patterns, each answering: *what recurring problem does this
solve, why does this solution work, and exactly how do I apply it to this stack?*

Patterns are organized by layer (Infrastructure → CI/CD → Reliability → Observability →
Incident Response → Integration), with a grammar that shows how they combine into complete
operational sequences. Five end-to-end playbooks apply those sequences to the scenarios
most likely to wake you up at 2am.

---

## Contents

```
dita/
├── maps/
│   └── runbook.ditamap          # Root map — 51 topics
├── patterns/
│   ├── overview/                # Library overview + 5 governing principles
│   ├── infrastructure/          # 4 patterns: Managed Service First, Container-First,
│   │                            #   Infrastructure as Code, Secrets Per Environment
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
│   └── r-grammar-reference.dita # Full dependency table for all 20 patterns
├── playbook/
│   ├── t-pb-initial-stack-setup.dita      # Build the full stack from scratch
│   ├── t-pb-production-deployment.dita    # Routine deploy + rollback
│   ├── t-pb-incident-response.dita        # Alert → triage → mitigate → resolve
│   ├── t-pb-backup-restore.dita           # Restore drill and disaster recovery
│   └── t-pb-integration-onboarding.dita   # Add a third-party API integration
├── lifecycle/
│   ├── c-solution-lifecycle.dita  # 5 stages: Setup → Mature Operations
│   └── c-pattern-lifecycle.dita   # 5 stages: Identified → Retired
├── troubleshooting/
│   ├── ts-deployment-failures.dita  # CI/CD pipeline failures (5 conditions)
│   ├── ts-database-issues.dita      # PostgreSQL + Neo4j failures (5 conditions)
│   └── ts-monitoring-gaps.dita      # Alert fatigue, blind spots (4 conditions)
└── glossary/                        # 15 glossentry topics

diagrams/
├── source/    # 25 Mermaid source files (.mmds) — one per pattern + grammar/lifecycle
└── png/       # 25 rendered PNGs (generated from source/)

runbook/
├── triage-prompt-template.md   # Fill this during incident triage; submit to AI assistant
└── credential-inventory.md     # Track all credentials, rotation schedule, last rotated

.github/
└── ISSUE_TEMPLATE/
    └── incident.md             # GitHub issue template for incident tracking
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

**New product from scratch** — follow the New SaaS Setup sequence in
`c-grammar-sequences.dita` (15 patterns, 3–5 days):
Managed Service First → Container-First → IaC → Secrets → Branch Per Env →
Idempotent Migration → Health Check → Zero-Touch Deploy → 3-2-1 Backup →
Backup Sentinel → External Monitor → Alert Aggregation → Structured Logs →
AI Triage → Structured Incident Response.

**Production alert received** — open `t-pb-incident-response.dita`.

**Restore from backup** — open `t-pb-backup-restore.dita`.

**Adding a payment integration** — open `t-pb-integration-onboarding.dita`.

---

## Rendering the DITA output

This library uses standard DITA 1.3 with OASIS public DTDs. Process with the
[DITA Open Toolkit](https://www.dita-ot.org/) (DITA-OT 4.x):

```bash
# HTML5 output
dita --input=dita/maps/runbook.ditamap --format=html5 --output=out/html5

# PDF output (requires the PDF2 plugin)
dita --input=dita/maps/runbook.ditamap --format=pdf --output=out/pdf
```

The `diagrams/png/` files are pre-rendered from the `.mmds` Mermaid sources.
To regenerate them after editing a source file:

```bash
# Requires @mermaid-js/mermaid-cli (npm install -g @mermaid-js/mermaid-cli)
for src in diagrams/source/*.mmds; do
  mmdc -i "$src" -o "diagrams/png/$(basename "$src" .mmds).png"
done
```

---

## Key operational files

| File | When to use |
|---|---|
| `runbook/triage-prompt-template.md` | During active incident — fill and submit to AI assistant |
| `runbook/credential-inventory.md` | Credential rotation schedule and audit |
| `.github/ISSUE_TEMPLATE/incident.md` | Open a GitHub issue for every P1/P2 incident |

---

## Design background

See [`design/solo_saas_operations_runbook_research_plan.md`](design/solo_saas_operations_runbook_research_plan.md)
for the research plan and requirements that produced this library.

Pattern structure follows Christopher Alexander's context / forces / solution formulation
(*A Pattern Language*, 1977). Information types follow Robert E. Horne's taxonomy
(principle, process, fact, concept, procedure), implemented as DITA `outputclass` variants
on standard OASIS 1.3 topic types — no DITA specializations.
