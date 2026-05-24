# Incident Triage Prompt Template

Use this template with an AI assistant (Claude or equivalent) during the Triage phase of
incident response. Fill in every field before submitting. Sanitize all fields: remove
customer PII, email addresses, user IDs, payment data, and credentials before pasting into
an AI session.

---

## Prompt

I am triaging a production incident. Please help me identify likely root causes and
verification steps for each hypothesis. Rank hypotheses from most to least likely based
on the evidence.

### System context

- **Stack**: FastAPI backend (Python), Astro frontend, PostgreSQL, Neo4j, deployed via
  GitHub Actions to [PLATFORM: Fly.io / AWS / other]
- **Incident severity**: [P1 / P2 / P3]
- **Incident started**: [YYYY-MM-DD HH:MM UTC]
- **Time since incident started**: [X minutes]

### Observed symptoms

<!-- Copy alert text from #ops-alerts. Describe what users are experiencing. -->
- Alert text: `[PASTE ALERT TEXT HERE]`
- User-facing impact: [e.g., "checkout returns 500", "login page loads but auth fails",
  "dashboard shows no data"]
- Affected endpoints: [e.g., POST /api/v1/checkout, GET /api/v1/user/profile]
- Error rate: [e.g., "100% of requests to /checkout" or "~15% of all API requests"]

### Recent changes

<!-- List the last 3–5 commits merged to main, from the GitHub Actions run history. -->
| When (UTC) | SHA (first 8) | Message |
|------------|---------------|---------|
| [TIME]     | [SHA]         | [commit message] |
| [TIME]     | [SHA]         | [commit message] |
| [TIME]     | [SHA]         | [commit message] |

### Log evidence

<!-- Paste 5–10 representative log lines from Datadog Logs for the incident window.
     SANITIZE: replace user emails with [EMAIL], user IDs with [USER_ID],
     card numbers with [CARD], and any other PII or credentials. -->

```
[PASTE SANITIZED LOG LINES HERE]
```

### Infrastructure status

<!-- Answer each question with current observation, or "not yet checked". -->
- Container status: [e.g., "all running" / "api container restarting" / "not checked"]
- Database connectivity: [e.g., "psql SELECT 1 returned OK" / "connection refused" / "not checked"]
- Last successful deployment: [e.g., "2026-05-23 01:45 UTC SHA abc12345" / "not checked"]
- Last backup sentinel timestamp: [e.g., "2026-05-23 02:00 UTC" / "not checked"]

### Hypotheses already considered

<!-- List any hypotheses you have already tested and ruled out, with the evidence. -->
- [HYPOTHESIS]: ruled out because [EVIDENCE]

### Request

Please provide:
1. Three to five ranked hypotheses for the root cause, most likely first.
2. For each hypothesis: one or two specific commands or checks to verify or refute it.
3. If the top hypothesis is confirmed, the fastest mitigation action.

---

## How to use this template

1. Open the template in a text editor or copy it into your AI assistant session.
2. Fill in every field. Incomplete fields produce lower-quality hypotheses.
3. For the log evidence field: go to Datadog Logs, filter by `service:api` and the
   incident time window, and export 5–10 relevant log lines. Remove any PII.
4. Submit the filled template to the AI assistant.
5. For each hypothesis returned: evaluate it against your knowledge of the system.
   Mark each as Plausible, Unlikely, or Ruled Out in the GitHub incident issue.
6. For the top Plausible hypothesis: run the verification command and record the result.
7. If the result contradicts the hypothesis, add the contradiction to the template's
   "Hypotheses already considered" section and resubmit.

## Prompt hygiene rules

- **Never paste credentials**: API keys, database passwords, webhook secrets.
- **Never paste PII**: customer email addresses, names, payment card numbers, user IDs
  that could identify individuals.
- **Never paste internal IP addresses or hostname details** that could expose network
  topology.
- Replace sensitive values with `[REDACTED]`, `[EMAIL]`, `[USER_ID]`, etc.
- If in doubt about whether a value is sensitive: redact it.
