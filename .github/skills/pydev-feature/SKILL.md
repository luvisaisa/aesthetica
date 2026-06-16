---
name: pydev-feature
description: 6-step focused workflow aligned to the retained circular loop
---

# PyDev Feature

Structured workflow for a single feature, module, or focused refactor.

## Workflow

### Step 1 — Intake and scope

1. Read `dev-doc/main/TOC.md`, `ARCHITECTURE.md`, and `CURRENT-STATE.md`.
2. Read `dev-doc/main/TODO.md` only if the work belongs to the active lane.
3. If workflow routing or instruction ownership is in scope, also read:
   - `dev-doc/main/COMMAND-TOC.md`
   - `dev-doc/main/ONBOARDING.md`
   - `.github/hooks/hooks.json`
4. Define success criteria, owned files, and explicit non-goals.

### Step 2 — Stage-2 packet

1. Confirm the retained execution owner for this slice.
2. Capture the local verify gate and expected integration path.
3. If the slice is no longer bounded, escalate to `/pydev-workflow`.

### Step 3 — Bounded execution

1. Make focused edits in the approved file set.
2. Use the retained specialist that matches the slice: `refactor-agent`, `docs-agent`, `python-agent`, `typescript-agent`, `rust-agent`, or `scripts-agent`.
3. Do not fold unrelated cleanup into the slice.

### Step 4 — Local verify

1. Run the smallest existing checks that cover the change.
2. Use `/verify` as the reporting owner.
3. Resolve material failures before requesting integration.

### Step 5 — Integrate

1. Hand the verified slice to `git-manager-agent`.
2. Attempt merge in the local `integrator` clone first.
3. If conflicts appear, open a bounded conflict lane and record `REQUIRES INSPECTION` where ambiguity remains.

### Step 6 — Integration verify and close

1. Run the stage-7 integration gate.
2. If the merged state passes, route to `release-agent`, `docs-agent`, `/sprint`, or `/session-handoff` as needed.
3. Record unresolved runtime, test, or daemon follow-up as `REQUIRES INSPECTION`.

## Output format

Feature summary: current stage, files changed, local verify result, integration
result, and closeout follow-up.
