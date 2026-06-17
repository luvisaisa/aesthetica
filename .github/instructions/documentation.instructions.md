---
applyTo: "**/*.md,**/*.mdx"
---

# Documentation Review — CHAOS-AI

## Scope

All markdown files in active instruction and documentation surfaces: `README.md`,
`dev-doc/`, `.github/`, `AGENTS.md`, `.codex/`, and `.agents/skills/`.

Legacy markdown surfaces such as `CLAUDE.md`, `.claude/`, and `.cursor/`, when
present, should be treated as migration/provenance inputs rather than active
authority.

## Archive Rule

- Treat `archive/` as historical material, not normal working context.
- Do not use archived docs as current requirements or implementation guidance unless the user explicitly asks for historical comparison or provenance.
- If an active doc links to an archived file, interpret that link as background only.

## Critical Review Checks

### Content Quality
- Documentation must match current code behavior. Flag claims that contradict the codebase.
- All code examples must be syntactically valid and use current API signatures.
- File paths referenced must exist in the repository. Flag dead links to nonexistent files.
- No placeholder text (Lorem ipsum, TODO, TBD) in committed documentation.

### Structure
- Agent files (`.github/agents/*.md`) must have YAML frontmatter with: name, description, model, tools, mcp-servers.
- Skill files (`.github/skills/*/SKILL.md`) should define trigger/usage guidance and workflow steps appropriate to the skill.
- Overlay skill files (`.agents/skills/*/SKILL.md`) should follow the same structure as their canonical or derived counterpart.
- Instruction files (`.github/instructions/*.instructions.md`) must have `applyTo` frontmatter.
- All headings must use ATX style (`#`), not underline style.

### Conventions
- No emojis in documentation files — use ASCII markers ([OK], [FAIL], [NEW], [+], [-]).
- Use backtick fencing for code blocks with language identifiers.
- Tables must be properly aligned.
- Internal links: use relative paths from repository root.

### Living Documents
- `dev-doc/main/TODO.md` — task tracking, must have status markers.
- `dev-doc/main/DEV-LOG.md` — implementation history, most recent entry first.
- `dev-doc/main/CHANGELOG.md` — follows Keep a Changelog format.
- `dev-doc/main/ARCHITECTURE.md` — must reflect current module structure.

## What NOT to Flag
- Line length in markdown (no hard wrap enforced).
- Minor grammar issues that don't affect clarity.
- Formatting in auto-generated files (CHANGELOG entries from scripts).
