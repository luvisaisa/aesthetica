---
name: checkpoint
description: pause and summarize progress, await user confirmation before continuing
---

# Checkpoint — Structured Progress Snapshot

Capture a structured snapshot of current progress, decisions, and next steps.
Accepts an optional label argument (defaults to timestamp if omitted).

## Phases

### 1. Capture State

Gather concrete project state:

```bash
git branch --show-current
git status --short
git log --oneline -5
```

Read `dev-doc/main/TODO.md` and tally tasks: pending / in-progress / done.

### 2. Summarize Progress

List what was accomplished since the last checkpoint or session start.
Focus on concrete deliverables: files created, tests passing, features working.
If the work changed workflow policy or instruction routing, name the canonical `.github` surfaces touched and any deferred runtime follow-up.

### 3. Document Decisions

Record architectural or design decisions made and their rationale.
Omit if no decisions were made.

### 4. Identify Blockers

Flag anything stuck, unclear, or needing user input.
Use `REQUIRES INSPECTION` for unresolved runtime, test, or daemon follow-up that sits outside the approved edit scope.
Omit if nothing is blocked.

### 5. Plan Next Steps

List what should happen next in priority order. Be specific — name files,
functions, or tasks from TODO.md.

## Output Format

```
[CHECKPOINT] {label}

progress:
- {what was done}

decisions:
- {decision}: {rationale}

state:
  branch: {branch}
  uncommitted: {count} files
  todos: {done}/{total} complete

blockers:
- {blocker} (if any)

next:
1. {next step}
2. {next step}

Continue or redirect?
```

## Git Integration

After displaying the checkpoint, offer:
> Create a checkpoint commit (`git commit -m "checkpoint: {label}"`)? [y/N]

If confirmed, stage all changes and commit. Otherwise leave working tree as-is.

## When to Use

- When requested by user (`/checkpoint`, "save progress", "mark checkpoint")
- After completing a logical chunk of complex work
- Before architectural decisions that change direction
- When complexity increases and the plan needs validation
- At token budget checkpoints (see dev-doc/main/ARCHITECTURE.md)

**Always pause and wait for user confirmation before continuing work.**
