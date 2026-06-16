---
name: review
description: run a stage-aware code review with review-agent and place the result in the local or integration gate
---

# Review

Run high-signal review on the requested diff or file set, then report where the
workflow should route next.

## Arguments

- `$TARGET` — `staged`, `unstaged`, `branch:name`, or `file:path`
- `$MODE` — optional gate context: `local` or `integration`

## Workflow

1. Determine whether the review supports:
   - stage 4 local verify before the merge attempt, or
   - stage 7 integration verify after the local `integrator` merge
2. Gather the relevant diff and enough surrounding file context to judge
   correctness, security, error handling, and workflow fit.
3. Use `review-agent` when the review scope is large enough to benefit from the
   retained specialist.
4. Keep the review read-only and severity-ranked.
5. Route findings:
   - must-fix defects return the work to execution or debugging
   - clean review allows the next gate to advance
   - ambiguous ownership or release risk becomes `REQUIRES INSPECTION`
6. If the change touches canonical instructions, hooks, or workflow docs, review
   those surfaces against the retained circular workflow instead of treating
   runtime overlays as authority.

## Output

```text
[REVIEW]
mode: {local | integration}
target: {target}
owner: review-agent

findings:
- {severity} {file}:{line} — {issue}

gate status: {[OK] advance | [FAIL] return to execution | [BLOCKED] requires inspection}
next route: {verify | debug-agent | refactor-agent | git-manager-agent | docs-agent}
```
