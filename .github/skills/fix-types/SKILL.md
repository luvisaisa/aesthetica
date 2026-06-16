---
name: fix-types
description: fix type errors reported by mypy or typescript
---

# Fix Types — Type-Error Resolution Workflow

Target: user-provided path or `scripts/ src/cw/` by default.

---

## Phase 1 — Scan (baseline errors)

```bash
mypy {TARGET} --ignore-missing-imports 2>&1
```

Record: **before_count** = total errors. Save full output for categorization.

---

## Phase 2 — Categorize

Group every error into one of these buckets:

| Category | mypy codes | Example |
|----------|-----------|---------|
| Missing return types | `[return]`, `[return-value]` | `Missing return statement` |
| Missing param types | `[no-untyped-def]`, `[arg-type]` | `Function is missing a type annotation` |
| Incompatible types | `[assignment]`, `[type-arg]` | `Incompatible types in assignment` |
| Import issues | `[import]`, `[no-redef]` | `Cannot find implementation or library stub` |
| Attribute errors | `[attr-defined]`, `[union-attr]` | `has no attribute "foo"` |
| Return mismatches | `[return-value]`, `[override]` | `Incompatible return value type` |

Report counts per category.

---

## Phase 3 — Prioritize

Fix in this order (highest confidence first):

1. **Missing return type annotations** — add `-> ReturnType` to function signatures
2. **Missing parameter type annotations** — add `: ParamType` to function params
3. **Incompatible assignments** — fix type mismatches, add casts or narrow types
4. **Import issues** — add `TYPE_CHECKING` blocks for circular imports, fix stubs

---

## Phase 4 — Fix (one category at a time)

For each category in priority order:

1. Read the file(s) with errors in that category.
2. Apply fixes to source files.
3. Re-verify after each category before moving to the next:

```bash
mypy {TARGET} --ignore-missing-imports 2>&1
```

Record the error count after each category pass.

### Fix Strategy Rules

- **Prefer precise types** — use `str`, `int`, `list[str]` over `Any`.
- **Use `Any` only as last resort** — and always add a `# TODO: narrow type` comment.
- **Use `TYPE_CHECKING`** for circular imports:
  ```python
  from __future__ import annotations
  from typing import TYPE_CHECKING
  if TYPE_CHECKING:
      from module import SomeType
  ```
- **Add `py.typed` marker** if the package is missing one (`touch src/{pkg}/py.typed`).
- **Use `# type: ignore[code]`** only for genuine false positives — always include the error code and a reason comment.
- **Add `None` checks** for `Optional` types before access.

---

## Phase 5 — Verify (final check)

```bash
mypy {TARGET} --ignore-missing-imports 2>&1
```

Record: **after_count** = remaining errors.

---

## Phase 6 — Report

```
[Fix Types] Complete

Before: {before_count} errors
After:  {after_count} errors  (Δ -{fixed_count})

── Fixed by category ───────────────────
  Missing return types:     {n} fixed
  Missing param types:      {n} fixed
  Incompatible assignments: {n} fixed
  Import issues:            {n} fixed

── Files modified ──────────────────────
  {file}: {summary of changes}

── Remaining (manual review needed) ────
  {file}:{line} [{code}] — {message}
    → Suggestion: {concrete fix guidance}

── Type ignores added ──────────────────
  {file}:{line} — # type: ignore[{code}] — {reason}
```

---

## Rules

- Never add blanket `# type: ignore` without an error code.
- Do NOT run the full test suite here — that's `/verify`'s job.
- If a fix would change runtime behavior (e.g., adding a None guard that alters control flow), flag it for manual review instead of applying silently.
- Track every `# type: ignore` added — these are tech debt and should be minimized.
