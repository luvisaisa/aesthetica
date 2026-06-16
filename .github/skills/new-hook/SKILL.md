---
name: new-hook
description: create or extend a canonical workflow-policy hook in .github/hooks
---

# New Hook

Create or extend a canonical workflow-policy hook for the retained circular
workflow.

## When to use

- add a new guard, reminder, sync, or parity check to `.github/hooks/*`
- register a canonical hook in `.github/hooks/hooks.json`
- tighten workflow enforcement around routing, planning, verification, merge
  gates, or closeout
- replace runtime-only or legacy hook behavior with canonical `.github` policy

## Workflow

1. Read the relevant workflow surfaces first:
   - `.github/hooks/hooks.json`
   - the affected canonical `.github/skills/*/SKILL.md` or `.github/agents/*.md`
   - `dev-doc/plans/active/qa-audit/circular-workflow-baseline.md` when the hook
     reinforces a stage or gate
2. Classify the change before editing:
   - `new canonical hook` — add a new `.github/hooks/*.ps1` script and register it
   - `existing hook extension` — update an existing canonical hook script
   - `runtime follow-up only` — `.codex/hooks.json` parity note after canonical
     policy is already correct
3. Implement the canonical change with `scripts-agent` ownership when script work
   is non-trivial.
4. Update `.github/hooks/hooks.json` so matcher, phase, and script wiring match
   the intended stage of the circular workflow.
5. If the workflow contract changed, update the owning canonical docs or skills
   before documenting any runtime-registration follow-up.
6. Keep `.codex/hooks.json` as runtime registration only; never move canonical
   policy ownership out of `.github/hooks/*`.
7. Route the result through `/verify` for the smallest useful local gate. If the
   change affects shared workflow policy, plan for the later `integrator` merge
   attempt and integration verify pass as well.

## Output

```text
[NEW HOOK]
classification: {new canonical hook | existing hook extension | runtime follow-up only}
stage impact: {stages affected}

canonical updates:
- {path} — {why it changed}

verify route:
- local: {smallest useful gate}
- integration: {needed later or not needed}

follow-up:
- runtime registration: {none | .codex/hooks.json note}
- docs sync: {none | owning docs}

requires inspection:
- {item or none}
```
