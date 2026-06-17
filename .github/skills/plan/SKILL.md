---
name: plan
description: create a stage-aware scoped plan packet for the retained circular workflow
---

# Plan

Create an execution-ready plan for non-trivial work and make the next stage
explicit.

## Workflow

1. **Frame the goal**
   - define the deliverable
   - list in-scope, out-of-scope, assumptions, and success criteria
2. **Gather active context**
   - `dev-doc/main/TOC.md`
   - `dev-doc/main/ARCHITECTURE.md`
   - `dev-doc/main/CURRENT-STATE.md`
   - `dev-doc/main/ROADMAP.md`
   - `dev-doc/main/TODO.md` only if the request overlaps the active lane
   - `dev-doc/plans/active/qa-audit/circular-workflow-baseline.md` when workflow behavior is in scope
   - if workflow enforcement, command routing, or instruction ownership is in scope:
     - `dev-doc/main/COMMAND-TOC.md`
     - `dev-doc/main/ONBOARDING.md`
     - `.github/hooks/hooks.json`
3. **Choose the stage-3 owner**
   - select the retained execution agent or direct-skill route
   - if the route is still fuzzy, send the problem through `brainstorm-agent` or `project-audit` first
4. **Decompose the work**
   - tasks, dependencies, critical path, and explicit non-goals
5. **Design verification**
   - define the smallest useful local gate for stage 4
   - define the expected integration gate for stages 5-7
6. **Design closeout**
   - note which docs, publish checks, and handoff artifacts stage 8 will require
7. **Mark unknowns**
   - anything ambiguous becomes `REQUIRES INSPECTION`

## Output

```text
[PLAN]
summary: {scope and direction}
current stage: 2 scoped plan
stage 3 owner: {retained agent or direct skill}

files:
- create: {paths}
- modify: {paths}
- review: {paths}

verification:
- local gate: {command or review path}
- integration gate: {command or review path}

closeout:
- docs: {owning docs or none}
- handoff: {artifact needed}

risks:
- {risk}

requires inspection:
- {item or none}
```

## Constraints

- use `dev-doc/main/TOC.md`, not retired TOC variants
- prefer exact file paths over vague areas
- keep canonical `.github` ownership separate from runtime `.codex` registration notes
