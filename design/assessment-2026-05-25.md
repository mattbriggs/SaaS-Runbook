# Solo SaaS Operations Runbook Assessment

Requested output path: `design/assessment-2026-05-25.md`  
Assessment performed: 2026-05-24  
Scope reviewed: `README.md`, `design/solo_saas_operations_runbook_research_plan.md`, the DITA map, representative pattern topics, playbooks, troubleshooting topics, Mermaid/PNG inventory, `runbook/triage-prompt-template.md`, `runbook/credential-inventory.md`, and `.github/ISSUE_TEMPLATE/incident.md`.

## Executive Summary

The content is a strong, coherent pattern library for a solo-operated SaaS. Its biggest strengths are structure, domain focus, repeated pattern format, and practical operational coverage across infrastructure, CI/CD, reliability, observability, incident response, and integrations. The DITA map is well organized, the root map parses with `xmllint --noout`, and the repository includes the supporting templates the README promises.

The main path to a 9/10 artifact is not adding more theory. It is tightening evidence, validation, and operational specificity: prove the examples, replace placeholders with configurable conventions, add source links where claims are made, create a lightweight freshness/review process, and add stronger safety gates around risky production operations.

## Scorecard

| # | Category | Score |
|---|---|---:|
| 1 | Audience Fit and Strategic Focus | 8 |
| 2 | Coverage and Completeness | 8 |
| 3 | Pattern-Language Architecture | 9 |
| 4 | Actionability of Playbooks and Procedures | 7 |
| 5 | Technical Accuracy and Operational Safety | 7 |
| 6 | Security, Privacy, and Credential Handling | 8 |
| 7 | Incident Response Readiness | 8 |
| 8 | Backup, Restore, and Resilience | 7 |
| 9 | Information Architecture, DITA Quality, and Maintainability | 8 |
| 10 | Evidence, Validation, and Source Traceability | 6 |

## 1. Audience Fit and Strategic Focus: 8/10

### Reasoning and Findings

The library has a clear audience: a solo developer operating a specific SaaS stack with AI assistance. The focus is unusually crisp. The README, DITA overview, governing principles, and pattern taxonomy all reinforce the same operational model.

The stack baseline is concrete enough to prevent generic DevOps advice: FastAPI, Astro, PostgreSQL, Neo4j, GitHub Actions, Docker, Cloudflare, Datadog, Sentry, Stripe, S3/R2. The "solo operator plus AI assistant" model is also well reflected in the incident triage template and AI-assisted pattern.

The main limitation is that the content sometimes assumes a fairly advanced operator. Some steps say "create Terraform modules," "configure Datadog alerts," or "restore Neo4j" without defining the minimum viable configuration, decision threshold, or expected result. That makes it better as a pattern library than as a first-run operating manual.

### Suggestions to Reach 9

- Add a "minimum viable operations" path for the first production launch: what must be implemented before first customer, before first paid customer, and before meaningful scale.
- Add short operator profiles: "pre-revenue solo founder," "paid customers under 100," "regulated/customer-data-heavy app." Map each profile to required patterns.
- Mark every pattern with an effort level and operational maturity stage.
- Add a one-page "start here if this is your first SaaS" entry point that routes the reader into the grammar without requiring them to understand the whole library first.

## 2. Coverage and Completeness: 8/10

### Reasoning and Findings

Coverage is broad and mostly balanced. The repo includes 20 patterns, 5 playbooks, 3 troubleshooting topics, lifecycle content, grammar references, glossary entries, diagrams, and operational templates. The major solo SaaS concerns are represented: deployment, rollback, backups, monitoring, alerts, logs, incidents, payments, webhooks, secrets, and credential inventory.

The gaps are mostly around operational edges rather than missing major categories. There is limited coverage for cost monitoring, capacity planning, legal/compliance data handling, customer communication during incidents, dependency management, vulnerability management, domain/email deliverability, and routine production maintenance. The integration layer is heavily payment/webhook oriented, which is useful but narrower than the research plan's broader third-party API scope.

### Suggestions to Reach 9

- Add patterns or troubleshooting topics for cost guardrails, dependency/vulnerability updates, domain/DNS failure, email deliverability, and customer incident communications.
- Add a "routine operations calendar" covering weekly, monthly, quarterly, and annual checks.
- Add a production readiness checklist that links each checklist item to an existing pattern or playbook.
- Expand integration coverage beyond Stripe-style APIs to OAuth refresh, rate limits, API quota exhaustion, and third-party outage response.

## 3. Pattern-Language Architecture: 9/10

### Reasoning and Findings

This is the strongest dimension. The pattern structure is consistent: problem, context, forces, solution, diagram, components, implementation steps, stack configuration, variants, related patterns, and validation status. The grammar gives the library a real architecture rather than a pile of separate docs.

The Alexander-style framing works well for operations because it preserves judgment. The patterns explain why a move is appropriate, not only what command to run. The dependency layers and named sequences give a solo operator a way to compose patterns into real operating flows.

This category is already at 9. The main remaining improvement would be stronger bidirectional traceability between patterns, playbooks, and validation evidence.

### Suggestions to Maintain or Strengthen 9

- Add frontmatter-like metadata consistently to every pattern: owner, last reviewed, next review, maturity, prerequisites, and tested platforms.
- In each playbook phase, explicitly list the pattern IDs being applied.
- Add a generated dependency graph or table that can be checked for broken cross-references.
- Add "anti-patterns" for common bad choices, such as self-hosting monitoring too early or relying only on provider-managed backups.

## 4. Actionability of Playbooks and Procedures: 7/10

### Reasoning and Findings

The playbooks are practical and time-oriented, especially incident response and production deployment. They include commands, expected sequencing, and post-conditions. The incident triage prompt is immediately usable and appropriately warns against sharing PII and credentials.

The actionability weakens where placeholders appear in commands and where procedures rely on unstated local configuration. Examples include `your-app-production`, `api.example.com`, `BACKUP_BUCKET`, `MY_BACKUP_BUCKET`, `[DATE]`, and `[Name]`. Placeholders are acceptable in templates, but for executable runbooks they should be centralized and named as environment variables or configuration records.

Some playbook steps also need explicit "stop conditions." For example, database restore, emergency manual deploy, secret rotation, and terminating database connections should say when to pause, what evidence must be captured first, and what rollback is available.

### Suggestions to Reach 9

- Add a `runbook/environment-profile.md` template containing canonical values: app names, bucket names, health URLs, dashboard links, escalation contacts, and production branch names.
- Replace repeated placeholder examples with references to named variables from the environment profile.
- Add expected outputs to every high-risk command.
- Add "do not proceed unless" gates before production database, deployment, credential, and DNS changes.
- Add a dry-run or drill mode for every playbook where possible.

## 5. Technical Accuracy and Operational Safety: 7/10

### Reasoning and Findings

The technical advice is generally plausible and aligned with common practice: managed services first, separate secrets per environment, health checks, idempotent migrations, structured logs, verified backups, single alert channel, and webhook signature verification.

There are a few places where the content should be tightened before being treated as production-safe. Some commands are illustrative but may not work exactly as written across macOS/Linux/GitHub Actions, managed service variants, or async FastAPI deployments. For example, database URL pool parameters are not universally handled by simply appending `pool_size` to the URL; SQLAlchemy pool configuration often belongs in engine creation. `stat -c%s` is GNU-specific. Neo4j backup/restore behavior differs by edition and managed Aura capability. RDS storage scaling and parameter updates have timing and maintenance implications that deserve explicit cautions.

The content would benefit from a test harness or validation record for snippets that are presented as runnable.

### Suggestions to Reach 9

- Add a "verified on" block to every code-heavy pattern with OS, service version, CLI version, and test date.
- Split illustrative snippets from tested snippets with clear labels.
- Add platform variants for Linux/GitHub Actions/macOS where commands differ.
- Add safety warnings for destructive or high-blast-radius commands: terminating DB connections, `VACUUM FULL`, production restores, secret rotation, rollback, and manual deploys.
- Add a snippet validation script or CI job that extracts shell blocks and runs lint/static checks where possible.

## 6. Security, Privacy, and Credential Handling: 8/10

### Reasoning and Findings

Security gets serious attention. The credential inventory warns not to store values. The AI triage template includes prompt hygiene rules. The patterns include secrets per environment, credential isolation, payment idempotency, and webhook signature verification. That is strong coverage for a solo SaaS runbook.

The remaining gaps are governance and enforcement. The credential inventory is still a manual Markdown table with placeholders. There is no explicit access review checklist, least-privilege IAM policy example, secret scanning requirement, dependency vulnerability process, audit log review process, or incident-specific compromise checklist beyond immediate rotation.

AI usage is treated carefully, but the prompt hygiene rules could be made enforceable through a redaction checklist or local sanitizer script.

### Suggestions to Reach 9

- Add a quarterly access review playbook for GitHub, cloud provider, Stripe, Datadog, Sentry, database users, and CI tokens.
- Add minimum IAM policy examples for backup write, backup read, deploy, and monitoring.
- Add secret scanning requirements for GitHub Advanced Security, `gitleaks`, or an equivalent.
- Add a local log redaction checklist or script reference for AI triage.
- Add a breach-response branch of the incident playbook with evidence preservation, provider log review, customer notification decision points, and credential revocation order.

## 7. Incident Response Readiness: 8/10

### Reasoning and Findings

Incident response is one of the best-developed areas. The structured incident playbook has phases, targets, severity levels, issue creation, AI triage, mitigation, monitoring, resolution, and post-incident updates. The GitHub issue template exists, and the triage prompt is practical.

The main weakness is that customer communication and escalation are underdeveloped. A solo operator still needs predefined messages, status page criteria, vendor support paths, and thresholds for when to notify customers. The current content is excellent for technical triage, but less complete for operational communication under stress.

There is also a subtle risk around AI-assisted triage: the process asks the AI for hypotheses but does not require a "no action without local verification" gate in every path.

### Suggestions to Reach 9

- Add customer communication templates for P1/P2 incidents: initial notice, update, resolution, postmortem.
- Add vendor escalation links and account identifiers to the environment profile.
- Add a status page decision tree: when to post, when to update, when to resolve.
- Add an explicit rule that AI-proposed mitigations must be verified against local evidence before execution.
- Add incident metrics fields: time to acknowledge, time to mitigate, time to resolve, customer impact count, and follow-up owner/date.

## 8. Backup, Restore, and Resilience: 7/10

### Reasoning and Findings

The backup material is thoughtful: 3-2-1 backup, backup sentinel, restore drills, checksum verification, sentinel JSON, and restore-to-target-before-cutover. The playbook rightly warns not to restore directly into live production without validation.

The gap is depth around real disaster recovery. The content does not fully define RPO/RTO per data class, restore ordering for PostgreSQL plus Neo4j consistency, PITR vs. dump tradeoffs, encryption/key recovery, backup immutability, region outage scenarios, or how to validate application-level consistency after restore.

The backup sentinel pattern is useful, but it should be paired with a restore evidence record. A backup system is only as good as the last successful restore drill.

### Suggestions to Reach 9

- Add an RPO/RTO table by service and data type.
- Add a restore drill log template with duration, backup age, checksum result, row-count checks, app smoke tests, and deviations.
- Add PITR guidance for PostgreSQL when paid transactions or high-write activity exist.
- Add backup immutability/versioning guidance, including object lock or equivalent.
- Add cross-store consistency checks for PostgreSQL and Neo4j after restore.
- Add encryption key recovery and cloud account lockout scenarios.

## 9. Information Architecture, DITA Quality, and Maintainability: 8/10

### Reasoning and Findings

The information architecture is disciplined. The root DITA map is easy to understand, and the README accurately describes the major structure. Topic types, output classes, diagrams, glossary entries, and related links show a serious documentation architecture. The root map parsed cleanly with `xmllint --noout`.

The maintainability risk is that there is no visible build/validation automation in the repo. The README explains DITA-OT commands, but I did not see a Makefile, CI workflow, DITA-OT config, link checker, diagram regeneration script, or generated output verification. The `.github/ISSUE_TEMPLATE/incident.md` file exists, but README file discovery via normal `rg --files` hides `.github` by default, so onboarding would benefit from an explicit repository manifest or validation command.

### Suggestions to Reach 9

- Add `make validate-docs`, `make render-html`, and `make render-diagrams` commands.
- Add a CI workflow that validates DITA XML, checks links/images, and renders HTML.
- Add a diagram regeneration script instead of only a shell loop in the README.
- Add a content inventory generated from the DITA map so README counts stay accurate.
- Add review metadata and next-review dates to all topics.

## 10. Evidence, Validation, and Source Traceability: 6/10

### Reasoning and Findings

This is the weakest category. The research plan contains citation markers and names likely source families, but the final pattern topics mostly claim validation without linking to test evidence, official docs, issue records, or exact source URLs. Many patterns say "validated" with "Solo Operator Review, Initial Release," but that reads more like an editorial status than empirical validation.

The content is credible, but a future operator would have to trust the author rather than inspect the basis. For operational runbooks, especially around backups, payments, secrets, and production deployment, source traceability matters.

### Suggestions to Reach 9

- Add a `references/` file or DITA reference topic with exact source URLs, access dates, and which patterns each source supports.
- Replace generic validation notes with evidence records: command output, test environment, reviewer, date, and linked issue/PR.
- Downgrade any pattern not tested end-to-end from `validated` to `draft` or `emerging`.
- Add official docs links for provider-specific procedures: GitHub Environments, Stripe webhooks/idempotency, FastAPI deployment, PostgreSQL backup/restore, Neo4j backup/restore, Datadog monitors, Fly.io/ECS health checks.
- Add an annual source freshness review because several recommendations depend on changing provider behavior.

## Highest-Leverage Improvements

1. Add a docs validation/build workflow so the library can prove it renders and links correctly.
2. Create an environment profile template and replace repeated placeholders with named values from that profile.
3. Add evidence-based validation records and source traceability for all patterns marked `validated`.
4. Add production safety gates and expected outputs to high-risk playbook commands.
5. Add customer communication/status page material to the incident response flow.
6. Add restore drill evidence templates and RPO/RTO tables.
7. Add security governance routines: access review, secret scanning, IAM least privilege, and compromise handling.

## Bottom Line

This is already a credible 8-ish operational knowledge base and a 9-level pattern-language structure. To make the whole artifact a 9, the next iteration should focus on proof, precision, and drills: tested commands, linked sources, repeatable validation, explicit production gates, and operational records that show the runbook has been exercised under realistic conditions.
