---
name: sprint-full
description: deep documentation unification for the retained circular workflow and its hook-facing surfaces
---

# Sprint Full

Use this for deep documentation cleanup when ordinary `/sprint` is not enough.

## Purpose

1. audit retained workflow docs for drift
2. reconcile gate language, ownership, and hook-surface statements
3. consolidate duplicates into canonical active surfaces
4. retire stale docs only after references are cleared

## Active documentation surfaces

- `README.md`
- `AGENTS.md`
- `dev-doc/main/TOC.md`
- `dev-doc/main/COMMAND-TOC.md`
- `dev-doc/main/ONBOARDING.md`
- `dev-doc/main/ARCHITECTURE.md`
- `dev-doc/main/CURRENT-STATE.md`
- `dev-doc/main/ROADMAP.md`
- `dev-doc/main/CHANGELOG.md`
- `dev-doc/main/DEV-LOG.md`
- active plan documents under `dev-doc/plans/active/`

Treat `archive/` as historical-only unless the task explicitly involves
retirement or provenance work.

## Workflow

### Phase 1 — Baseline

Establish the retained workflow surfaces, current version context, and active documentation ownership.

### Phase 2 — Loop audit

Check retained workflow docs for:

- wrong file paths
- stale retained-agent ownership
- missing stage or gate transitions
- contradictions between canonical `.github/hooks/hooks.json` statements and runtime-registration notes
- accidental reintroduction of legacy authority

### Phase 3 — Consolidation

Merge duplicated workflow guidance into the correct canonical surface and update references.

### Phase 4 — Retirement review

Record stale documentation candidates before destructive cleanup.

### Phase 5 — Sync

Apply the validated facts back into the active living docs and closeout packet.

## Guardrails

- do not assume `web-ui/` exists
- do not create or require dead documentation surfaces
- do not delete active docs without clearing references first
- keep `.github/hooks/*` canonical and document `.codex/hooks.json` as runtime registration only

## Output format

Sprint-full summary: docs audited, docs updated, retirement candidates, follow-up items.
