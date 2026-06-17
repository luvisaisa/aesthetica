---
name: pm
description: start the project manager workflow for the retained circular agent loop
---

# PM

Activate the canonical `pm-agent` behavior and manage the current request as a
stage in the retained circular workflow.

## Steps

1. Activate `.github/agents/pm-agent.md`.
2. Classify the request into the current loop stage:
   - intake / route
   - scoped plan
   - bounded execution
   - local verify
   - integrator merge attempt
   - conflict lane
   - integration verify
   - publish / cleanup / handoff
   - next cycle
3. Assign the primary owner:
   - planning -> `planning-agent` or `/plan`
   - execution -> retained execution agent via `/pydev-feature` or `/pydev-workflow`
   - verification -> `/verify` with `test-agent`, `review-agent`, `security-agent`, or `debug-agent`
   - integration -> `git-manager-agent`
   - closeout -> `release-agent`, `docs-agent`, `/sprint`, `/session-handoff`
4. Treat `.github/hooks/hooks.json` and `.github/hooks/*` as the canonical workflow-enforcement layer.
5. Treat `.codex/hooks.json` as runtime registration context only.
6. If the request enters mid-cycle, resume from the current stage instead of restarting the loop.

## Quick reference

**Retained intake and planning:**
- `pm-agent`
- `planning-agent`
- `brainstorm-agent`
- `project-audit`

**Retained execution:**
- `refactor-agent`
- `docs-agent`
- `python-agent`
- `typescript-agent`
- `rust-agent`
- `scripts-agent`

**Retained quality and integration:**
- `test-agent`
- `review-agent`
- `security-agent`
- `debug-agent`
- `git-manager-agent`
- `release-agent`

**Retained workflow skills:**
- `/plan`
- `/pydev-feature`
- `/pydev-workflow`
- `/verify`
- `/sprint`
- `/sprint-full`
- `/session-handoff`

See `.github/agents/pm-agent.md` for the canonical loop rules.

