---
name: Production Incident
about: Record and track a production incident through detection, triage, mitigation, and resolution.
title: "INCIDENT [YYYY-MM-DD HH:MM UTC] [SERVICE] P[SEVERITY] — [brief description]"
labels: incident
assignees: ''
---

## Incident Summary

| Field | Value |
|-------|-------|
| **Severity** | P1 / P2 / P3 (delete inapplicable) |
| **Status** | Detected / Triaging / Mitigating / Monitoring / Resolved |
| **Started** | YYYY-MM-DD HH:MM UTC |
| **Detected by** | Alert in #ops-alerts / User report / Routine check |
| **Affected service** | API / Frontend / Database / Backup / Monitoring |
| **Blast radius** | All users / Subset of users / Internal only |

---

## Phase 1: Detect

**Alert or symptom observed**:
<!-- Copy the alert text from #ops-alerts or describe the user report -->

**Severity determination**:
<!-- Why is this P1/P2/P3? What is the user-facing impact? -->

**Time to detect**: ___ minutes from incident start

---

## Phase 2: Triage

**Hypotheses** (from AI-Assisted Triage):

| # | Hypothesis | Status | Evidence |
|---|------------|--------|----------|
| 1 | | Plausible / Ruled Out | |
| 2 | | Plausible / Ruled Out | |
| 3 | | Plausible / Ruled Out | |

**Investigation commands run and results**:
```
# Command:
# Result:

# Command:
# Result:
```

**Root cause identified**:
<!-- One sentence: what broke and why -->

**Time to triage**: ___ minutes from detect

---

## Phase 3: Mitigate

**Mitigation applied**:
<!-- What change was made to restore service? Rollback / restart / config change / etc. -->

**Actions taken** (with timestamps):
- [HH:MM UTC] Action taken
- [HH:MM UTC] Result observed

**Service restored**:
- [ ] Health endpoint returns 200
- [ ] Error rate returned to baseline
- [ ] Customer-facing test passed

**Time to mitigate**: ___ minutes from detect

---

## Phase 4: Resolve

**Root cause confirmed**: <!-- One sentence -->

**Permanent fix required**: Yes / No
<!-- If yes: create a follow-up issue or link to the PR that fixes it -->

**Follow-up issue**: #___

**Runbook update applied**: Yes / No / In progress
<!-- Per Post-Incident Runbook Update pattern: troubleshooting topic, pattern validation,
     alert threshold update — due within 24 hours -->

**Runbook update PR**: #___

**Time to resolve**: ___ minutes from detect

---

## Post-Incident Checklist

- [ ] Incident issue phases are all complete
- [ ] Root cause documented (one sentence minimum)
- [ ] Permanent fix issue created (if applicable)
- [ ] Runbook update PR opened (within 24 hours)
- [ ] Alert threshold reviewed (was this detected by monitoring or by a user?)
- [ ] Pattern validation updated in relevant pattern topic
