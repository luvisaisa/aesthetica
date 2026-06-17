---
name: sprint
description: sync only the living docs needed for a verified circular-workflow closeout
---

# Sprint

Sync only the living docs affected by meaningful, verified progress.

## When to use

- after stage 7 passes and stage 8 needs owning-doc updates
- after workflow behavior changes in retained agents or skills
- after file additions or removals affect discoverability
- after closeout needs a concise living-doc refresh instead of a full doc audit

## Active living docs

- `README.md`
- `dev-doc/main/TOC.md`
- `dev-doc/main/COMMAND-TOC.md`
- `dev-doc/main/ONBOARDING.md`
- `dev-doc/main/ARCHITECTURE.md`
- `dev-doc/main/CURRENT-STATE.md`
- `dev-doc/main/ROADMAP.md`
- `dev-doc/main/CHANGELOG.md`
- `dev-doc/main/DEV-LOG.md`

Update `dev-doc/main/TODO.md` only when the work belongs to the active lane.

## Workflow

1. Gather recent context from the diff, the verify artifacts, and the integration result.
2. Update the canonical agent and skill surfaces first when workflow behavior changed.
3. Update `dev-doc/plans/active/qa-audit/circular-workflow-baseline.md` if the retained loop contract changed.
4. Update only the living docs that own the changed facts.
5. Refresh `dev-doc/main/TOC.md` only if the file inventory changed.
6. Respect `.github/hooks/hooks.json` as the canonical policy reference and `.codex/hooks.json` as runtime registration context only.
7. Preserve `REQUIRES INSPECTION` items for unresolved runtime, test, daemon, or merge-cleanup follow-up.

## Guardrails

- do not sync docs for work that failed stage 7 unless the doc itself records the failure state
- do not bulk-update unrelated docs just because the command was invoked
- do not restore legacy authority surfaces as active guidance

## Output format

Sprint summary: docs updated, workflow facts synchronized, remaining follow-up.
