# Restore Drill Log

Record every restore drill and disaster recovery event here. A backup that has never
been restored is unproven. Quarterly drills are the minimum; monthly is recommended
for products with paid customers.

---

## Drill Record Template

Copy this block for each drill. Fill every field — blank fields indicate an
incomplete drill.

```
## Drill [YYYY-MM-DD]

**Type:** [ ] Routine drill   [ ] Disaster recovery (actual incident)
**Operator:** 
**Database(s) restored:** [ ] PostgreSQL   [ ] Neo4j   [ ] Both
**Backup copy used:** [ ] Copy 1 (primary S3)   [ ] Copy 2 (DR region)   [ ] Copy 3 (R2)

### Backup Selection
Backup timestamp:
Backup age at time of drill:
Sentinel file last_backup:
SHA-256 from sentinel:

### Download
Download start time (UTC):
Download end time (UTC):
Download duration:
File size (bytes):
Checksum match: [ ] Yes   [ ] No — deviation: 

### Restore Execution
Restore start time (UTC):
Restore end time (UTC):
Restore duration:
Restore target (host/db):
pg_restore exit code:
Fatal errors in restore.log: [ ] None   [ ] Yes — list:

### Data Verification
| Table | Expected Row Count | Actual Row Count | Match |
|---|---|---|---|
| (key table 1) | | | |
| (key table 2) | | | |
| (key table 3) | | | |

### Migration Check
Alembic revision at backup time:
Alembic revision after upgrade head:
Migrations applied: [ ] None needed   [ ] Applied — list:

### Application Smoke Tests
[ ] Health endpoint /health/ready returns 200
[ ] Health endpoint /health/live returns 200
[ ] Key read query succeeds (describe):
[ ] Key write query succeeds (describe):
[ ] No errors in application logs during smoke test

### Neo4j (if applicable)
Neo4j backup timestamp:
Node count after restore:
Relationship count after restore:
Application can query Neo4j: [ ] Yes   [ ] No

### Cross-Store Consistency (if both restored)
Referential check (describe):
Result: [ ] Consistent   [ ] Inconsistencies found — describe:

### Cleanup
Restore target dropped: [ ] Yes   [ ] Skipped (disaster recovery)
Test data cleaned up: [ ] Yes   [ ] N/A

### Timing Summary
| Phase | Duration |
|---|---|
| Download | |
| Checksum verify | |
| Restore | |
| Migration | |
| Smoke tests | |
| **Total** | |

### Deviations from Playbook
(List any step that did not match the playbook exactly, with the actual outcome)

### Action Items
(Any follow-up work identified during this drill)
| # | Action | Owner | Due |
|---|---|---|---|
| | | | |

### Next Drill Due
Date:
Database(s):
Notes:
```

---

## Drill History Index

| Date | Type | Databases | Duration | Passed | Issues |
|---|---|---|---|---|---|
| | | | | | |

---

## Notes on Drill Cadence

- **Monthly** (recommended for paid customers): rotate which backup copy you test
  (Copy 1, Copy 2, Copy 3 in sequence).
- **Quarterly** (minimum for all deployments): test full restore including Neo4j and
  cross-store consistency check.
- **After schema changes**: run a drill within 30 days of any migration that alters
  primary key or foreign key constraints.
- **After provider changes**: run a drill any time you change the backup bucket,
  region, or encryption key.
