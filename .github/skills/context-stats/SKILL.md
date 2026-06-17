---
name: context-stats
description: show knowledge database statistics
---

# Context Stats — Knowledge Database Dashboard

Display a comprehensive overview of the project knowledge database.

## Arguments

None required.

## Steps

### 1. Gather Statistics

```bash
python3 scripts/context_commands.py stats
```

### 2. Display Dashboard

```
[Context Stats] Knowledge Database Dashboard
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  Overview
  ────────
  Total entries:    <N>
  Database size:    <size> KB
  Schema version:   <version>
  Last sync:        <ISO timestamp or "never">
  Tracked files:    <N>

  Entries by Category
  ───────────────────
  architecture:     <N>  (XX%)
  best-practice:    <N>  (XX%)
  decision:         <N>  (XX%)
  ...

  Top Tags (by frequency)
  ───────────────────────
  1. python (42)  2. fastapi (31)  3. auth (28)

  Coverage Gaps (categories with <5 entries)
  ──────────────────────────────────────────
  ⚠ feature-spec: 2 entries
  ⚠ research: 1 entry

  Memories
  ────────
  Active: <N> | Inactive: <N> | Agents with context: <N>
```

### 3. Identify Gaps

Highlight categories with <5 entries as coverage gaps.
Suggest content types the user could add.

## Error Handling

- Missing DB: `[Context Stats] ✗ Knowledge DB not found — run /context-sync`
- Empty DB: show zeros and suggest `/context-sync` or `/context-add`
