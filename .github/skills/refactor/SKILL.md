---
name: refactor
description: execute a bounded refactor with refactor-agent, then route through verify and integrator gates
---

# Refactor

Execute a bounded structural cleanup without changing behavior, then move the
result through the retained verification and integration loop.

## Arguments

- `$TARGET` — file or directory to refactor
- `$GOAL` — the structural improvement to make

## Workflow

1. Confirm the refactor is stage-3 bounded execution work, not feature work.
2. Inspect the target, nearby dependencies, and the smallest relevant tests.
3. Use `refactor-agent` when the change needs multi-step sequencing; otherwise
   keep the work equally incremental and behavior-safe.
4. Refactor in small steps, preserving public behavior and existing boundaries.
5. Run the smallest useful local gate for the changed scope.
6. Route the result to `/verify` as the stage-4 local gate owner.
7. After local verify passes, the next workflow step is the `git-manager-agent`
   merge attempt in the local `integrator` clone, followed by stage-7
   integration verify.
8. If the refactor changes workflow, doc ownership, or hook policy wording,
   route closeout through `docs-agent` and `/sprint` during stage 8.

## Guardrails

- do not widen a refactor into feature delivery
- do not skip the local verify gate
- if test coverage is missing or behavior cannot be proven, mark
  `REQUIRES INSPECTION`
- if merge conflicts appear later, keep resolution bounded to the conflict set

## Output

```text
[REFACTOR]
target: {target}
goal: {goal}
owner: {refactor-agent | direct bounded execution}

changes:
- {file} — {structural change}

gate status:
- local verify: {pending | passed | failed}
- next route: {verify | git-manager-agent | docs-agent | debug-agent}

requires inspection:
- {item or none}
```
