---
name: lint-check
description: run lint check without auto-fixing — report-only mode
---

# Lint Check

Run linting in report-only mode. Shows violations without fixing them. Use `/fix-lint` to auto-fix.

## Arguments
- `$PATH` — path to check (default: `src/ scripts/ tests/`)

## Steps
1. Run `ruff check {path} --no-fix` for Python
2. Run `npm run lint` for TypeScript (if applicable)
3. Report:
   - Total violations by category
   - Per-file breakdown
   - Auto-fixable vs manual-fix count

## Output
```
[LINT CHECK]
violations: {total} ({auto_fixable} auto-fixable)
- {rule}: {count} occurrences
  {file}:{line} — {message}

run /fix-lint to auto-fix {auto_fixable} violations
```
