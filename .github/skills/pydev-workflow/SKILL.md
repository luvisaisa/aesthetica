---
name: pydev-workflow
description: 12-step project delivery workflow aligned to the retained circular loop
---

# PyDev Workflow

Full project delivery workflow. Start at step 01 or resume from a numbered step.

## Entry point

Parse arguments for a step number (for example `07` or `step 7`). If found,
jump to that step. Otherwise start at step 01.

## Workflow

### Step 01 — Intake

- read `dev-doc/main/TOC.md`, `ARCHITECTURE.md`, and `CURRENT-STATE.md`
- identify the current request, owner candidates, and likely deliverables

### Step 02 — Route

- decide whether `pm-agent`, `planning-agent`, `brainstorm-agent`, or `project-audit` must act first
- confirm whether the request is entering a new cycle or resuming one mid-stream

### Step 03 — Scoped plan

- produce or refresh the stage-2 plan packet
- define scope, non-goals, execution owner, and required gates

### Step 04 — Wave design

- split the work into bounded execution waves
- route each wave to `/pydev-feature` or a retained specialist where appropriate

### Step 05 — Bounded execution

- implement the current wave only
- keep edits inside the approved file set

### Step 06 — Local verify

- run targeted tests, review, security, or lint checks
- record the stage-4 local verification bundle

### Step 07 — Integrator merge attempt

- hand the verified wave to `git-manager-agent`
- attempt the merge in the local `integrator` clone first

### Step 08 — Conflict lane

- if the merge fails, open a bounded conflict lane
- use `debug-agent`, `review-agent`, `security-agent`, or `docs-agent` only where needed
- unresolved ambiguity becomes `REQUIRES INSPECTION`

### Step 09 — Integration verify

- run the smallest integration checks that prove the merged state still holds
- record the stage-7 integration verification bundle

### Step 10 — Publish and doc sync

- use `release-agent`, `docs-agent`, `/sprint`, or `/sprint-full` as needed
- keep canonical `.github` workflow-policy text ahead of runtime-registration notes

### Step 11 — Handoff and cleanup

- prepare `/session-handoff`
- record cleanup posture, publish state, and remaining follow-up

### Step 12 — Next cycle

- return control to PM with the next-cycle brief
- continue with the next scoped wave only after the new intake or plan gate is clear

## Output format

Project summary: current stage reached, files changed, verification status,
integration status, and next-cycle route.

