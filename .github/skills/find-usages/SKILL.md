---
name: find-usages
description: comprehensive reference finder — all usages of a symbol, classified by type
---

# Find Usages

Find every reference to a symbol across the codebase. Classify and report. Never modify code.

## Arguments

- `$ARGUMENTS` — symbol name to search for (function, class, variable, type alias, constant)

## Phases

### Phase 1 — Identify Symbol Type

Read the definition to determine what kind of symbol this is:
```bash
# Find definition
grep -rn "def $ARGUMENTS\|class $ARGUMENTS\|$ARGUMENTS\s*=" --include="*.py" src/ scripts/
grep -rn "function $ARGUMENTS\|const $ARGUMENTS\|type $ARGUMENTS\|interface $ARGUMENTS\|export.*$ARGUMENTS" --include="*.ts" --include="*.tsx" src/
```
Classify as: **function**, **class**, **variable/constant**, **type alias**, or **method**.

### Phase 2 — Search All References

Run targeted searches (adjust file types to match the project):
```bash
# All references in source
grep -rn "$ARGUMENTS" --include="*.py" src/ scripts/
# All references in tests
grep -rn "$ARGUMENTS" --include="*.py" tests/
# Import statements specifically
grep -rn "import.*$ARGUMENTS\|from.*import.*$ARGUMENTS" --include="*.py" src/ scripts/ tests/
```
For classes, also search for inheritance:
```bash
grep -rn "($ARGUMENTS)\|($ARGUMENTS," --include="*.py" src/ scripts/
```

### Phase 3 — Classify Each Usage

Assign every match to exactly one category:

| Category | Pattern |
|----------|---------|
| **Definition** | `def {symbol}`, `class {symbol}`, `{symbol} =` (top-level assignment) |
| **Import** | `from X import {symbol}`, `import X.{symbol}` |
| **Call / Invocation** | `{symbol}(`, `await {symbol}(` |
| **Reference** | `{symbol}.attr`, `x = {symbol}`, passed as argument |
| **Type annotation** | `-> {symbol}`, `: {symbol}`, `List[{symbol}]`, `Optional[{symbol}]` |
| **Subclass** | `class Foo({symbol})` |
| **Test** | any match inside `tests/` directory |
| **String/Comment** | inside quotes or after `#` — note but deprioritize |

### Phase 4 — Map Dependencies

Determine:
- **Downstream** — what files/modules depend on this symbol (importers + callers)
- **Upstream** — what this symbol depends on (its own imports and calls)
- **Blast radius** — how many files would be affected by renaming/removing this symbol

### Phase 5 — Report

```markdown
## [Find Usages] {symbol}

**Symbol type:** {function|class|variable|type}
**Defined at:** {file}:{line}
**Total references:** {count} across {file_count} files

### Usage Table

| File | Line | Type | Context |
|------|------|------|---------|
| {file} | {line} | Definition | `def {symbol}(args):` |
| {file} | {line} | Import | `from module import {symbol}` |
| {file} | {line} | Call | `result = {symbol}(data)` |
| {file} | {line} | Type | `def foo() -> {symbol}:` |
| {file} | {line} | Test | `assert {symbol}(x) == y` |

### Dependency Summary

- **Imported by:** {count} files — {list}
- **Called from:** {count} functions — {list}
- **Subclassed by:** {count} classes — {list} (if class)
- **Blast radius:** {low|medium|high} — {reasoning}

### Safe to Modify?

{yes/no} — {reasoning based on blast radius, test coverage, and public API exposure}
```

## Rules

- **Never modify code** — read-only analysis
- Search `src/`, `scripts/`, and `tests/` — skip `venv/`, `node_modules/`, `__pycache__/`
- If symbol is ambiguous (e.g., common name like `get`), include file context to disambiguate
- Always include the context snippet (trimmed to ~60 chars) for each usage
