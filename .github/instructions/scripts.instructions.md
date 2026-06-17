---
applyTo: "scripts/**/*,*.sh,*.ps1,Dockerfile*,docker-compose*.yml,.github/workflows/**/*"
---

# Scripts, CI/CD & Infrastructure Review — CHAOS-AI

## Scope

This applies to shell scripts, PowerShell scripts, Dockerfiles, docker-compose files, GitHub Actions workflows, and anything in `scripts/`.

## Critical Review Checks

### Shell Scripts
- Must start with `#!/usr/bin/env bash` (not `#!/bin/bash`).
- Must use `set -euo pipefail` in the first few lines.
- All variables must be quoted: `"$VAR"` not `$VAR`.
- No hardcoded paths — use variables or `$(dirname "$0")` for relative paths.
- Flag `rm -rf /` or any recursive delete without safeguards.
- No secrets in script files — use environment variables.

### PowerShell Scripts
- Use `$ErrorActionPreference = 'Stop'` at the top.
- Prefer cmdlet names over aliases (e.g., `Get-ChildItem` not `dir`, `Remove-Item` not `rm`).

### Dockerfiles
- Pin base image versions (e.g., `python:3.11-slim`, not `python:latest`).
- Use multi-stage builds when possible.
- Run as non-root user in production images.
- Minimize layer count — combine related `RUN` commands.
- `COPY` requirements files before source code for better layer caching.

### GitHub Actions
- Pin action versions to full SHA, not tags (e.g., `actions/checkout@abcdef123`, not `@v4`).
- Use `${{ secrets.* }}` for credentials — never hardcode.
- Set `permissions` explicitly — do not rely on defaults.

### Database Migrations (Alembic)
- Migration files in `src/cw/engine/alembic/versions/`.
- Every migration must have both `upgrade()` and `downgrade()` functions.
- Data migrations must be idempotent.
- Flag destructive operations (DROP TABLE, DROP COLUMN) — require explicit comment justifying.

### General
- No `TODO` or `FIXME` without an associated issue number or task ID.
- Scripts must be cross-platform compatible where possible (document platform-specific scripts).
- Git operations: never use `--force` push. Use `--force-with-lease` only with justification.
- Process management: use `Stop-Process -Id <PID>` with specific PID. Never use name-based process killing.

## What NOT to Flag
- Script formatting — no auto-formatter enforced for shell/PS1.
- Comments explaining non-obvious behavior — these are encouraged.
