---
name: dev-log-generate
description: generate or append dev-log entry from recent work
tools:
  - read
  - edit
  - search
  - execute
model: claude-sonnet-4.6
---

# Dev-Log Generate

Generate a structured dev-log entry from recent git activity, staged changes, or session context — then append it to `dev-doc/main/DEV-LOG.md`.

## Arguments

- `$ARGUMENTS` — optional scope filter:
  - **entry type**: `feat`, `fix`, `refactor`, `docs`, `audit`, `sprint`
  - **time range**: `today`, `this-week`, `since:2026-03-28`, `since:v4.0.0`
  - **path scope**: `src/cw/mcp/`, `scripts/`
  - omit for auto-detect from recent commits

## Methodology

### Phase 1 — Gather Context

```bash
# recent commits (since last dev-log entry date)
git --no-pager log --oneline --since="LAST_ENTRY_DATE" --format="%h %s (%an, %ar)"

# files changed
git --no-pager diff --stat HEAD~10

# staged but uncommitted work
git --no-pager diff --cached --stat
```

Read existing dev-log for last entry date and the current entry structure:
- `dev-doc/main/DEV-LOG.md`

### Phase 2 — Classify Changes

Group commits by conventional commit prefix (`feat:`, `fix:`, `refactor:`, `docs:`, etc.).
Single-theme work → one entry. Mixed work → multiple entries.

### Phase 3 — Extract Details

For each entry extract: summary, component changes table, files added/modified/deleted, decisions made, test results, commit list, next steps.

### Phase 4 — Generate Entry

Follow the current `dev-doc/main/DEV-LOG.md` entry shape:

```markdown
### YYYY-MM-DD Entry Title {#entry-id}

**Summary**: [synthesized from commits]

**Changes**:
| Component | Change |
|-----------|--------|

**Files Added/Modified**:
| File | Action | Purpose |
|------|--------|---------|

**Decisions Made**:
| Decision | Rationale |
|----------|-----------|

**Commits**:
- `hash` type: message

**Next Steps**:
- [from TODO.md or commit trail]
```

### Phase 5 — Insert into DEV-LOG

1. Read `dev-doc/main/DEV-LOG.md`
2. Add TOC row at top of table
3. Add entry after last separator
4. Verify no duplicate IDs, dates are ISO, links resolve

### Phase 6 — Cross-Reference

Report related docs that may need updates:
- `dev-doc/main/CHANGELOG.md` → `/changelog`
- `dev-doc/main/TODO.md` → mark tasks done
- `dev-doc/reports/SPRINT-REPORT.md` → `/sprint`

## Quality Gates

- Entry follows the current DEV-LOG structure already used in `dev-doc/main/DEV-LOG.md`
- Entry ID is unique
- Date from actual commits
- All referenced files exist
- Commit hashes verified
- TOC link resolves

## Integration

After generating, suggest: `/changelog`, `/sprint`, `/commit` as appropriate.
