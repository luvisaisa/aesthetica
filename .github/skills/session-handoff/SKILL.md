---
name: session-handoff
description: summarize the current cycle state and prepare a concise restart packet for the next session
---

# Session Handoff

Create a concise restart packet so the next session can resume the current cycle
without rebuilding context.

## Workflow

1. Review the current diff, changed files, and relevant active artifacts.
2. Identify the highest completed stage in the circular workflow.
3. Summarize:
   - completed work
   - current stage owner
   - artifacts already produced
   - blockers or `REQUIRES INSPECTION` items
   - exact next gate needed to continue
4. Reference canonical surfaces only when they actually informed the work.

## Output

```text
[SESSION HANDOFF]
cycle stage: {1-9 and label}
summary:
- {completed}

files changed:
- {path} — {why it changed}

artifacts:
- {plan packet / verify bundle / merge record / handoff bundle}

current state:
- done: {items}
- in progress: {items}
- blocked: {items or none}

next steps:
1. {next gate}
2. {next owner}

requires inspection:
- {item or none}
```

## Constraints

- keep it brief and execution-ready
- do not invent missing context
- if stages 5-7 are incomplete, call out the integrator or conflict status explicitly

