---
name: agent-results
description: view results from completed background agents
---

# Agent Results

View results from completed background agents.

## Arguments

- `$AGENT_NAME` (optional) — specific agent to show results for; if omitted,
  show all completed agents.

## Steps

1. Read completed runtime state from `.codex/agent-state/`.
2. Summarize the selected agent or all completed agents.
3. If no completed agents exist, report that no results are available yet.

## Output format

### Single agent

```text
[Agent Results] test-agent — COMPLETED

Target: src/services/
Duration: 3m 42s
Files created: 6
Summary: 24 tests generated, coverage improved
```

### All agents

```text
[Agent Results] — All Completed

test-agent     | [OK] | 24 tests, 94% coverage
security-agent | [OK] | 3 findings (1 critical, 2 medium)
docs-agent     | [OK] | 4 files updated
```

If nothing has completed yet, say:

`No completed agents. Use /agent-status to check running agents.`
