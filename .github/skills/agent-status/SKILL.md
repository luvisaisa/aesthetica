---
name: agent-status
description: check status of running background agents
---

# Agent Status — Monitoring Dashboard

Display a structured dashboard of all running, idle, and completed agents.
No arguments needed.

## Phases

### 1. Scan State Files

Find all agent state files in the active runtime location:

```bash
ls -la .codex/agent-state/*.state.json 2>/dev/null
```

If no files exist, report `"No agents running. Use /agent-run or /pm to launch agents."` and stop.

### 2. Parse Status

For each `.codex/agent-state/{name}.state.json`, extract:

```bash
cat .codex/agent-state/{name}.state.json | python3 -m json.tool
```

Collect from each file:
- **name** — agent name (from filename or `agent` key)
- **status** — running / idle / complete / failed
- **phase** — current step or task description
- **last_activity** — most recent timestamp from `activity_log` or `updated_at`
- **files_touched** — list and count of files created or modified

### 3. Check for Blockers

Scan each state file for `"needs_input": true`. Record the agent name and
its `needs_input_reason` or `message` field.

### 4. Check for Conflicts

Compare `files_touched` across all agents. Flag any file path listed by
two or more agents as a conflict.

### 5. Display Dashboard

```
[AGENT STATUS]

| agent | status | phase | last activity | files touched |
|-------|--------|-------|---------------|---------------|
| {name} | {status} | {phase} | {time} | {count} |

blockers:
- {agent}: {what it needs}

conflicts:
- {file}: touched by {agent1} and {agent2}
```

Omit the blockers section if no agent has `needs_input: true`.
Omit the conflicts section if no file overlaps are found.

## When to Use

- To check on background agents dispatched via `/pm` or `/agent-run`
- Before dispatching new agents (avoid duplicate work)
- When an agent seems to be taking too long
- As part of the PM agent's monitoring loop

