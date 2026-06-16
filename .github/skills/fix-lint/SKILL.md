---
name: fix-lint
description: auto-fix linting issues with ruff and eslint
---

# Fix Lint — Auto-Fix Workflow

Target: user-provided path or `scripts/ tests/ src/` by default.

---

## Phase 1 — Scan (check-only baseline)

Capture the current violation count before touching anything.

```bash
ruff check {TARGET} --output-format=grouped 2>&1
```

Record: **before_count** = total violations reported.

---

## Phase 2 — Preview (dry-run diff)

Show exactly what ruff would auto-fix vs. what it cannot:

```bash
ruff check {TARGET} --fix --diff 2>&1
```

- Lines prefixed with `+`/`-` = safe auto-fixes ruff will apply.
- Violations absent from the diff = require manual intervention.

Report the split: `{auto_fixable}` auto-fixable, `{manual_needed}` need manual fixes.

---

## Phase 3 — Auto-Fix (apply safe fixes + format)

```bash
ruff check {TARGET} --fix
ruff format {TARGET}
```

Track which files were modified:

```bash
git diff --name-only
```

---

## Phase 4 — Verify (re-run check)

```bash
ruff check {TARGET} 2>&1
```

Record: **after_count** = remaining violations.

---

## Phase 5 — Report Remaining

For each unfixed violation, provide a manual fix suggestion:

```
[Fix Lint] Complete

Before: {before_count} violations
After:  {after_count} violations  (Δ -{fixed_count})
Files modified: {file_list}

── Auto-fixed ──────────────────────────
  {rule}: {count} instances across {n} files

── Remaining (manual fix needed) ───────
  {file}:{line} {rule} — {message}
    → Suggested fix: {concrete suggestion}

── JS/TS ───────────────────────────────
  (if applicable — see below)
```

---

## JS/TS Support (if applicable)

If the target contains `.js`, `.ts`, `.jsx`, or `.tsx` files:

```bash
npx eslint {TARGET} --fix 2>&1
npx eslint {TARGET} 2>&1
```

Append ESLint results to the report under the `JS/TS` section.

---

## Rules

- Never apply a fix that changes runtime logic — flag it as manual instead.
- If `--fix` introduces new violations (rare), revert with `git checkout -- {file}` and flag.
- Run `ruff format` after `ruff check --fix` to ensure consistent style.
- Do NOT run the full test suite here — that's `/verify`'s job.
