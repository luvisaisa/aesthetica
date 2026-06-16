---
applyTo: "**/*.py"
---

# Python Code Review — CHAOS-AI (cw)

## Stack

- Python 3.11+, FastAPI, SQLAlchemy 2.0 (async), Pydantic v2, pytest
- Linter: ruff (rules: E, F, I, N, UP, B, SIM, RUF), line-length 100
- Type checker: mypy strict (relaxed for `cw.mcp.*`)
- Package layout: `src/cw/` (hatchling build)

## Critical Review Checks

### Security
- Never commit secrets, tokens, or credentials — flag any hardcoded strings that look like secrets.
- All SQL must use parameterized queries (SQLAlchemy `bindparam` or `:param` syntax). Flag raw string interpolation in SQL.
- Validate all user input via Pydantic models before use. Flag unvalidated `request.body` or `dict` access.
- FastAPI endpoints must declare explicit response models and status codes.

### Async / Database
- Database sessions use `async with get_session() as session:` context manager (auto-commits on success, rolls back on exception). Do not manually call `session.commit()` outside this pattern.
- `os.kill(pid, 0)` does NOT work as a liveness probe on Windows — flag it. Use `psutil` or `ctypes.windll.kernel32.OpenProcess`.
- All async functions must be awaited. Flag missing `await` on coroutine calls.
- Never use blocking I/O (`open()`, `time.sleep()`, `subprocess.run()`) inside async functions — use `aiofiles`, `asyncio.sleep()`, `asyncio.create_subprocess_exec()`.

### Type Safety
- All public functions must have complete type annotations (parameters + return type).
- Use `from __future__ import annotations` for forward references.
- Prefer `X | None` over `Optional[X]`.
- Collections: use `list[T]`, `dict[K, V]` (lowercase) — not `List`, `Dict` from `typing`.

### Import Order (ruff I rules)
1. Standard library
2. Third-party
3. Local (`from cw.…`)

No relative imports outside of `__init__.py`.

### Patterns
- FastAPI dependency injection uses `Depends()` — B008 is intentionally suppressed.
- Pydantic models: use `model_config = ConfigDict(…)` not class-level `Config`.
- Error handling: custom exceptions inherit from a base in `cw.core`. Never catch bare `Exception` in library code.
- Prefer early returns over deep nesting.
- No emojis in source code — use ASCII markers ([OK], [FAIL], [+], [-]).
- Test files: `tests/**/*.py` may exceed line-length (E501 suppressed).

### Test Conventions
- Use `pytest` with `asyncio_mode = "auto"`.
- Test functions: `test_<unit>_<scenario>_<expected>`.
- Use fixtures from `conftest.py`; prefer factory fixtures over shared mutable state.
- Assert with plain `assert`, not `self.assertEqual`.

### Documentation
- Docstrings: Google style, only on public API functions/classes.
- Module-level docstrings for all `__init__.py`.

## What NOT to Flag
- Style/formatting — ruff handles this automatically.
- `B008` violations in FastAPI files (intentional).
- `E501` in test files (suppressed).
- Missing docstrings on private/internal functions.
