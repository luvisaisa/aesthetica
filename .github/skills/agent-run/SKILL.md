---
name: agent-run
description: quick-launch a single agent as a background task without full PM mode
---

# Agent Run

Quick-launch a single agent as a background task.

## Arguments

- `$AGENT_NAME` — which agent to run
- `$TARGET` — file path, directory, or task description

## Steps

1. Validate that the agent exists in the active registered set and canonical
   `.github/agents/` catalog.
2. Launch the agent as a background task with the supplied target.
3. Print confirmation and the follow-up commands to inspect status and results.

## Confirmation format

```text
[Agent Run] Launched {agent_name} on {target}

Check status: /agent-status
View results: /agent-results
```

## Canonical agent categories

### Orchestration

| Agent | Purpose |
|-------|---------|
| `pm-agent` | central dispatcher for coordinated multi-agent work |
| `planning-agent` | planning, decomposition, workflow routing |
| `brainstorm-agent` | divergent ideation and trade-off exploration |

### Quality

| Agent | Purpose |
|-------|---------|
| `test-agent` | test generation and validation |
| `review-agent` | high-signal code review |
| `security-agent` | security review |
| `docs-agent` | documentation sync |
| `refactor-agent` | safe structural cleanup |
| `debug-agent` | root-cause investigation |

### Language and domain specialists

Use the retained canonical `.github/agents/*.md` catalog for the full active list; retired agent surfaces are not launch targets.

## Notes

- Prefer `/pm` when you need coordinated multi-agent execution.
- Use `/agent-run` for one-off background work with a single agent.
