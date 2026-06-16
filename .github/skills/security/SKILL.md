---
name: security
description: run a stage-aware security review with security-agent and route the findings into workflow gates
---

# Security

Run a focused security review and report whether the current slice may advance
through the circular workflow.

## Arguments

- `$TARGET` — `staged`, `unstaged`, `branch:name`, or a specific file or directory
- `$MODE` — optional gate context: `local` or `integration`

## Workflow

1. Determine whether this security review belongs to:
   - stage 4 local verify before the `integrator` merge attempt, or
   - stage 7 integration verify after the merge attempt
2. Scope the review to the changed surface and the nearby trust boundaries:
   auth, secrets, injection paths, file and command execution, dependency risk,
   and input validation.
3. Use `security-agent` as the retained specialist when the scan is broader than
   a quick direct review.
4. Keep the review read-only. Do not fix findings inside this skill.
5. Report findings by severity and route them:
   - critical or high: block the gate and send work back to execution
   - medium: block or mark `REQUIRES INSPECTION` when exploitability is unclear
   - low: document for follow-up without pretending the issue is resolved
6. If the scan touches workflow policy, hook scripts, or instruction surfaces,
   confirm `.github/hooks/hooks.json` and `.github/hooks/*` remain the canonical
   policy layer.

## Output

```text
[SECURITY]
mode: {local | integration}
target: {target}
owner: security-agent

findings:
- {severity} {file}:{line} — {issue}

gate status: {[OK] advance | [FAIL] return to execution | [BLOCKED] requires inspection}
next route: {verify | debug-agent | refactor-agent | git-manager-agent | docs-agent}
```
