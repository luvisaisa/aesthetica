---
name: analyze
description: analyze codebase structure, file relevance, documentation freshness, and organizational consistency. supports scoped analysis via arguments.
---

# Analyze

Assess repository structure and documentation drift without changing files.

## When to use

- "analyze the codebase"
- "is this organized?"
- "what is stale or drifting?"

## Inputs

- optional scope: `all` (default), `structure`, `docs`, `config`, `tests`, `skills`, or a specific path

## Workflow

1. Orient on active repo surfaces:
   - `dev-doc/main/TOC.md`
   - `dev-doc/main/ARCHITECTURE.md`
   - `dev-doc/main/CURRENT-STATE.md`
2. Inventory only the requested scope.
3. Check for:
   - misplaced, empty, or unusually deep files
   - broken internal links or dead file references
   - naming drift across code, tests, docs, and `.github/skills/`
   - config or verification-command mismatches
   - stale canonical instruction references
4. Skip archive, generated output, and dependency directories unless the user explicitly asks for them.
5. Produce a read-only report with:
   - `critical`, `warning`, and `info` findings
   - exact file paths
   - `REQUIRES INSPECTION` where ownership or intent is unclear
   - next-step suggestions such as `/cleanup`, `/document`, `/toc-generate`, or `/refactor-plan`

## Output

```text
[ANALYZE]
scope: {scope}
summary: {2-3 lines}

critical:
- {finding}

warning:
- {finding}

info:
- {finding}

requires inspection:
- {item or none}

next steps:
- {recommended action}
```

## Constraints

- read-only
- do not invent missing ownership; use `REQUIRES INSPECTION`
- prefer active `.github/` surfaces and `dev-doc/main/TOC.md`
