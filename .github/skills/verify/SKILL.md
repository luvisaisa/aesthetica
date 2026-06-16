---
name: verify
description: run the smallest existing local or integration gate, then report the result as a workflow artifact
---

# Verify

Run the smallest existing verification suite that covers the requested or changed
behavior, then report whether the loop may advance.

## Gate modes

| Mode | Typical stage | Purpose |
|---|---|---|
| local | stage 4 | prove the bounded change is ready for integrator merge attempt |
| integration | stage 7 | prove the merged state still holds after the integrator merge attempt |

If the caller does not specify the mode, infer it from the current stage.

## Steps

1. Inspect the changed files, requested target, and current stage.
2. Determine whether this is a local gate or integration gate.
3. Run the smallest existing checks that cover the scope.
   - typical Python baseline in this repo:
     ```bash
     ruff check scripts/ tests/ src/
     mypy scripts/ src/cw/ --ignore-missing-imports
     python -m pytest {target-or-tests/} -v --tb=short
     ```
   - for documentation-only workflow, skill, or agent changes:
     ```text
     validate referenced paths exist
     confirm canonical hook statements match .github/hooks/hooks.json
     confirm runtime-registration notes still describe .codex/hooks.json as runtime-only
     confirm modified agent files keep required frontmatter
     ```
   - include broader checks only when shared surfaces changed
4. Report results in this format:
   ```text
   [Verify]
   mode: {local|integration}
   scope: {target}
   commands:
   - {command or doc check}

   results:
   - tests: {summary}
   - types: {summary}
   - lint: {summary}
   - docs/path parity: {summary}

   status: [OK] advance gate / [FAIL] return to execution / [BLOCKED] requires inspection
   next route: {git-manager-agent | release-agent | debug-agent | docs-agent | other}
   ```
5. If issues are found, list file:line references where possible and recommend the next retained owner.

Do not fix anything directly inside `/verify`; report outcomes and route follow-up work.
