---
name: test
description: run a targeted test or narrow validation slice; use verify for the broader workflow gate
---

# Test

Run the smallest existing test or validation slice that covers the requested
scope. `/test` is targeted execution; `/verify` owns the broader stage gate.

## Arguments

- `$TARGET` — optional path, test selector, marker, or directory
- `$MODE` — optional context: `local` or `integration`

## Workflow

1. Determine the narrowest useful target:
   - explicit test file or directory
   - source file mapped to the nearest test surface
   - selector or marker
   - full suite only when the caller explicitly asks for it or the scope truly
     requires it
2. Infer whether the run supports stage 4 local verify or stage 7 integration
   verify.
3. Use the existing project runner that matches the scope:
   - Python: `python -m pytest ...`
   - TypeScript: existing project test command for the targeted selector
   - documentation-only changes: path and ownership checks instead of unrelated
     code suites
4. Keep the run targeted and report failures with the likely follow-up owner.
5. If the caller needs lint, types, and integration posture together, route to
   `/verify`.

## Output

```text
[TEST]
mode: {local | integration}
target: {target}
commands:
- {command or doc check}

results:
- passing: {summary}
- failing: {summary or none}

next route: {verify | debug-agent | refactor-agent | docs-agent | git-manager-agent}
```
