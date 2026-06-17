---
name: context-sync
description: re-ingest markdown files into the knowledge database
---

# Context Sync — Knowledge Database Sync Workflow

Re-ingest markdown files into the knowledge database with before/after reporting.

## Arguments

`$ARGUMENTS` = optional mode flag: (empty) for incremental, `full` for full re-ingest.

## Steps

### 1. Check Current State

```bash
python3 scripts/context_commands.py stats --summary
```

Record baseline: total entries, last sync, tracked files.

### 2. Execute Sync

```bash
# Incremental (default)
python3 scripts/context_commands.py sync

# Full re-ingest
python3 scripts/context_commands.py sync --full
```

### 3. Report Results

```
[Context Sync] Sync complete (incremental)

  Files scanned:    <N>
  Files ingested:   <N> (new or changed)
  Files skipped:    <N> (unchanged)
  Errors:           <N>

  Before: <N> entries → After: <N> entries
  New: +<N> | Updated: ~<N> | Removed: -<N>
```

### 4. Verify

```bash
python3 scripts/context_commands.py stats --summary
```

Confirm entry count matches expected.

## Output Format

```
[Context Sync] ✓ <mode> sync — <files_ingested> files → +<new> new, ~<updated> updated | <total> entries
```

## Error Handling

- Missing script: report path error
- Sync errors: list failed files, continue with rest
- Large full sync (>500 entries): warn before clearing
