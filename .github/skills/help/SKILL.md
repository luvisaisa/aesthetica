---
name: help
description: show all available commands organized by category
---

# Help

Show the canonical command catalog. Natural-language requests should still map to these skills.

## Steps

1. Present the command list by category.
2. Treat `.github/skills/` and `.github/agents/` as canonical.
3. Use `dev-doc/main/TOC.md` only as the active file index, not as a command registry.

## Hook workflow model

- `.github/hooks/hooks.json` and `.github/hooks/*` are the canonical workflow-policy hook surfaces.
- `.codex/hooks.json` is the runtime registration shim that invokes canonical policy hooks and runtime-only mappings.
- When workflow enforcement changes, update canonical `.github` skills, agents, and docs first, then note any runtime, test, or daemon follow-up separately.

## Command Catalog

### Workflow
`/help`, `/getting-started`, `/plan`, `/checkpoint`, `/verify`, `/commit`, `/pr-prep`, `/changelog`, `/sprint`, `/sprint-full`, `/token-audit`, `/pydev-feature`, `/pydev-workflow`

### Analysis and review
`/analyze`, `/audit`, `/brainstorm`, `/debug`, `/explain`, `/trace`, `/find-usages`, `/review`, `/security`, `/refactor-plan`

### Implementation and scaffolding
`/new-service`, `/new-model`, `/new-endpoint`, `/new-route-handler`, `/new-adapter`, `/new-component`, `/new-context`, `/new-hook`, `/new-page`, `/migration`, `/migrate-check`, `/seed`

### Refactoring and fixes
`/cleanup`, `/extract`, `/rename-safe`, `/refactor`, `/fix-imports`, `/fix-lint`, `/fix-types`, `/fix-types-ts`, `/lint-check`

### Testing
`/test`, `/test-generate`, `/test-generate-ts`, `/test-edge-cases`

### Documentation and architecture
`/document`, `/api-docs`, `/architecture-sync`, `/dev-log-generate`, `/toc-generate`

### Context and orchestration
`/context-add`, `/context-search`, `/context-stats`, `/context-sync`, `/pm`, `/agent-run`, `/agent-status`, `/agent-results`

## Common routes

```text
new feature:      /plan -> /pydev-feature -> /verify -> /pr-prep
investigation:    /analyze or /audit -> targeted follow-up skill
doc sync:         /sprint -> /toc-generate if inventory changed
workflow policy:  .github/hooks/hooks.json -> affected .github skills/agents -> COMMAND-TOC/ONBOARDING -> runtime follow-up if needed
```

## References

- canonical skills: `.github/skills/`
- canonical agents: `.github/agents/`
- active file index: `dev-doc/main/TOC.md`
