---
applyTo: "**"
excludeAgent: "code-review"
---

# Slash Command Routing — Fuzzy Matching

Do not require exact `/command` syntax. Match by intent from natural language.
When a command intent is matched, route it to the canonical `.github` skill or
agent surface and execute that workflow rather than describing it.

## Canonical routing rule

- **Skill command:** `.github/skills/<command>/SKILL.md`
- **Agent activation:** `.github/agents/<agent-name>.md`
- **Bridge/root policy:** `.github/copilot-instructions.md` and
  `.github/instructions/*.instructions.md`

Legacy `archive/claude/*` command and skill paths are no longer canonical routing
targets.

## Repository routing notes

- use `dev-doc/main/TOC.md` as the active indexed reference for commands,
  skills, agents, and supporting docs
- prefer `.github/*` even if a legacy `.claude/*` or editor-specific mirror
  exists with similar wording
- treat `.codex/` and `.agents/skills/` as derivative/runtime overlays, not as
  the primary routing target

## Common fuzzy matches

| User intent | Canonical command |
|---|---|
| "verify", "run checks", "lint and test", "check everything" | `/verify` |
| "commit", "make a commit", "what should I commit?" | `/commit` |
| "help", "show commands", "what can I do" | `/help` |
| "checkpoint", "save progress" | `/checkpoint` |
| "handoff", "wrap up", "session summary" | `/session-handoff` |
| "plan this", "make a plan" | `/plan` |
| "debug this", "why is this failing?" | `/debug` |
| "explain this", "walk me through" | `/explain` |
| "trace this", "trace execution" | `/trace` |
| "find usages", "find references" | `/find-usages` |
| "write tests", "generate tests" | `/test-generate` |
| "run tests", "test it" | `/test` |
| "edge cases", "test unusual inputs" | `/test-edge-cases` |
| "refactor plan", "plan the refactor" | `/refactor-plan` |
| "rename X to Y", "safe rename" | `/rename-safe` |
| "extract this", "pull this out" | `/extract` |
| "document this", "add docs" | `/document` |
| "update architecture", "sync architecture" | `/architecture-sync` |
| "log this work", "update dev log" | `/dev-log-generate` |
| "new service", "create service" | `/new-service` |
| "new model", "create model" | `/new-model` |
| "new endpoint", "create route" | `/new-endpoint` |
| "new component", "create component" | `/new-component` |
| "migration", "db migration" | `/migration` |
| "fix lint", "linting issues" | `/fix-lint` |
| "fix types", "mypy errors", "tsc errors" | `/fix-types` or `/fix-types-ts` |
| "changelog", "what changed" | `/changelog` |
| "prep PR", "prepare pull request" | `/pr-prep` |
| "token audit", "context usage" | `/token-audit` |
| "project manager", "dispatch agents" | `/pm` |
| "run agent", "launch agent" | `/agent-run` |
| "agent status", "what's running" | `/agent-status` |
| "agent results", "show results" | `/agent-results` |
| "sync", "connect clones", "start watchers" | `/sync` |
| "project QA", "full QA", "holistic review" | `/project-qa` |
| "deep doc clean", "sprint full", "doc overhaul" | `/sprint-full` |

## Core command-to-file mapping

| Command | Canonical file |
|---|---|
| `/help` | `.github/skills/help/SKILL.md` |
| `/getting-started` | `.github/skills/getting-started/SKILL.md` |
| `/agent-run` | `.github/skills/agent-run/SKILL.md` |
| `/agent-status` | `.github/skills/agent-status/SKILL.md` |
| `/agent-results` | `.github/skills/agent-results/SKILL.md` |

## Skill routing rule

For slash commands that map directly to a skill, resolve to:

```text
.github/skills/<command>/SKILL.md
```

Examples:

- `/verify` -> `.github/skills/verify/SKILL.md`
- `/audit` -> `.github/skills/audit/SKILL.md`
- `/plan` -> `.github/skills/plan/SKILL.md`
- `/sprint` -> `.github/skills/sprint/SKILL.md`
- `/test-generate` -> `.github/skills/test-generate/SKILL.md`
- `/new-route-handler` -> `.github/skills/new-route-handler/SKILL.md`

## Agent routing rule

When the user requests an agent by name or intent, resolve to:

```text
.github/agents/<agent-name>.md
```

Examples:

- `python-agent` -> `.github/agents/python-agent.md`
- `pm-agent` -> `.github/agents/pm-agent.md`
- `git-manager-agent` -> `.github/agents/git-manager-agent.md`
- `docs-agent` -> `.github/agents/docs-agent.md`

