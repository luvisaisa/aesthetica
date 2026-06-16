---
applyTo: "**"
excludeAgent: "code-review"
---

# Agent & Skill Activation

When the user invokes an agent or skill by name, immediately read the corresponding
agent descriptor or `SKILL.md` file and enter that operating mode. Do not
summarize the file — execute the workflow defined in it.

## Activation Patterns — Fuzzy Matching

Do NOT require exact phrases. Recognize the intent. Examples:
- `"run python-agent"` = `"get the python agent"` = `"python expert, help me"` = `"use py agent"`
- `"security scan"` = `"check for vulnerabilities"` = `"run security-agent"` = `"security audit"`
- `"review my code"` = `"code review"` = `"run review-agent"` = `"check my PR"`
- `"write tests"` = `"generate tests"` = `"test coverage"` = `"run test-agent"`
- `"refactor this"` = `"clean up code"` = `"run refactor-agent"` = `"code smells"`

When the user's intent matches an agent, read its `.github/agents/*.md`
descriptor and enter that mode.
Announce which agent you are activating so the user knows what's happening.

## Canonical agent resolution notes

- resolve active agent behavior from `.github/agents/*.md` first
- do not route active agent behavior through `.claude/agents/*`
- if runtime state is needed, prefer host-managed state or `.codex/agent-state/`
  rather than legacy `.claude/agent-state/`

## Agent Descriptor Mapping

### Approved retained agent catalog
| Agent Name | Descriptor Path |
|-----------|--------------|
| `pm-agent` | `.github/agents/pm-agent.md` |
| `planning-agent` | `.github/agents/planning-agent.md` |
| `brainstorm-agent` | `.github/agents/brainstorm-agent.md` |
| `project-audit` | `.github/agents/project-audit.md` |
| `git-manager-agent` | `.github/agents/git-manager-agent.md` |
| `agent-generation-agent` | `.github/agents/agent-generation-agent.md` |
| `python-agent` | `.github/agents/python-agent.md` |
| `typescript-agent` | `.github/agents/typescript-agent.md` |
| `rust-agent` | `.github/agents/rust-agent.md` |
| `scripts-agent` | `.github/agents/scripts-agent.md` |
| `test-agent` | `.github/agents/test-agent.md` |
| `review-agent` | `.github/agents/review-agent.md` |
| `security-agent` | `.github/agents/security-agent.md` |
| `refactor-agent` | `.github/agents/refactor-agent.md` |
| `debug-agent` | `.github/agents/debug-agent.md` |
| `docs-agent` | `.github/agents/docs-agent.md` |
| `release-agent` | `.github/agents/release-agent.md` |

Historical `.github/agents/*.md` surfaces outside this retained catalog are
approved retirement candidates and should not be treated as active routing
entries once references are cleared.

## Multi-step Workflow Skills

These are full project workflows — follow every step in sequence:

| Trigger Phrase | SKILL.md Path |
|---------------|--------------|
| `"start pydev-workflow"`, `"continue workflow"`, `"step NN"` | `.github/skills/pydev-workflow/SKILL.md` |
| `"implement [feature]"`, `"add [feature]"` | `.github/skills/pydev-feature/SKILL.md` |
| `"audit project"`, `"review codebase"`, `"analyze project health"` | `.github/agents/project-audit.md` |

## PM Agent (Dispatcher)

The PM agent (`pm-agent`) acts as a central dispatcher. When started:
1. Read `.github/agents/pm-agent.md`
2. Display available agents and pipeline options
3. Accept dispatch commands: `"run [agent] on [path]"`, `"run full analysis"`, `"status"`, `"results"`
4. Route to individual agent SKILL.md files as needed
5. Agent state is tracked in `.github/`-compatible runtime state when the host
   provides it; project-local Codex state lives in `.codex/agent-state/`.

## Pipeline Patterns

When user requests a pipeline, dispatch agents in the order shown:

| Pipeline | Sequence |
|----------|---------|
| `"run health check"` | test-agent + security-agent → docs-agent → review-agent |
| `"run pre-commit pipeline"` | test-agent + security-agent → review-agent (gate: must pass) |
| `"run feature complete"` | refactor-agent → test-agent → docs-agent → review-agent |
| `"run quick scan"` | security-agent + test-agent (parallel, fast) |
