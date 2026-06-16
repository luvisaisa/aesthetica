# CHAOS Copilot Instructions

## Canonical authority stack

This repository treats `.github/` as the canonical instruction, routing, agent,
and skill layer for Copilot/GPT-family runtimes.

Use this priority order:

1. `.github/copilot-instructions.md`
2. `.github/instructions/*.instructions.md`
3. `.github/agents/*`
4. `.github/skills/*`
5. `AGENTS.md`
6. `.codex/` and `.agents/skills/` as derivative/runtime overlays

Legacy `CLAUDE.md`, `.claude/`, and `.cursor/` surfaces, when present, are not
active authority unless the task explicitly requires migration or historical
provenance.

## Core repo facts

- active file index: `dev-doc/main/TOC.md`
- active task board: `dev-doc/main/TODO.md`
- durable architecture: `dev-doc/main/ARCHITECTURE.md`
- operational snapshot: `dev-doc/main/CURRENT-STATE.md`
- planned sequencing: `dev-doc/main/ROADMAP.md`
- remote default baseline: `origin/master`
- local integration clone/actor: `integrator`
- `web-ui/` is historical and currently absent

## Context discovery protocol

Read living docs first, then drill into canonical surfaces:

1. `dev-doc/main/TOC.md`
2. `dev-doc/main/TODO.md`
3. `dev-doc/main/ARCHITECTURE.md`
4. `dev-doc/main/CURRENT-STATE.md`
5. `dev-doc/main/ROADMAP.md`

Use targeted reads before broad search. Do not treat `archive/` as current
authority.

## Execution baseline

- prefer `.github/*` over legacy `.claude/*` or `.cursor/*`
- keep `.codex/` runtime-only
- keep `.agents/skills/` overlay-only
- use parameterized SQL, typed interfaces, and existing repo verification flows
- no emojis in source or docs; use ASCII markers such as `[OK]` and `[FAIL]`
- never push directly to `main`; never force-push

## Project overview

CHAOS is a local-first multi-agent AI workspace for the terminal.

| Layer | Tools |
|-------|-------|
| Backend | Python 3.11+, FastAPI, SQLAlchemy 2.0 (async), Pydantic v2 |
| Frontend | Next.js 16, React 19, TypeScript, shadcn/ui, Tailwind v4 |
| Database | PostgreSQL (raw SQLAlchemy, no ORM magic) |
| Testing | pytest, Vitest |
| Linting | ruff, ESLint |
| Types | mypy strict, tsc strict |
