---
name: cleanup
description: unify project organization — rename, deduplicate, archive stale files, flatten deep nesting, enforce naming conventions. the action counterpart to /analyze.
model: claude-opus-4.6
tools: [read, edit, search, execute]
---

# cleanup: Project Organization Unification

act on `/analyze` findings — rename files, deduplicate content, archive stale code,
flatten deep nesting, and enforce consistent naming across the project.

**this skill modifies files.** always work on a feature branch, checkpoint before bulk changes, and verify after each phase.

## when to apply this skill

- after `/analyze` produces findings — this is the action step
- user says "clean up", "organize the project", "fix the structure", "deduplicate", "archive old files"
- user asks "flatten this", "rename these to match convention", "unify the naming"
- spring cleaning, post-refactor tidying, onboarding prep

## relationship to /analyze

```
/analyze (read-only)  →  findings report  →  /cleanup (modifies files)
```

`/analyze` identifies problems. `/cleanup` fixes them. always run `/analyze` first — never clean blind.

## arguments

| argument | what it does |
|----------|-------------|
| (none) | run `/analyze` first, then act on all findings |
| `{path}` | clean a specific directory |
| `duplicates` | find and resolve duplicate/near-duplicate files |
| `stale` | archive files not updated in >90 days |
| `naming` | enforce naming conventions across the project |
| `nesting` | flatten deeply nested directories |
| `legacy` | identify and archive legacy/dead code |
| `all` | full cleanup — every category |

## cleanup process

### phase 0: preparation (always runs)

1. create or verify feature branch
2. gather `/analyze` findings (or run `/analyze` if none exist)
3. read CURRENT-STATE.md for context
4. if the cleanup touches workflow policy, routing, or instruction ownership, inspect `.github/hooks/hooks.json` and the affected canonical `.github` skills or agents first
5. checkpoint — stash as safety net
6. **[CHECKPOINT]** present proposed changes, wait for user confirmation

### phase 1: duplicate resolution

- find exact duplicates (md5 comparison)
- find near-duplicates (similar names, overlapping content)
- for each: diff, propose which to keep, merge, update imports
- verify with ruff after each resolution

### phase 2: stale file archival

- identify files not modified in 90+ days
- filter out intentionally stable files (templates, reference docs)
- check if stale files are imported by active code
- archive to `archive/` with `git mv`, update references
- add note to `archive/README.md`

### phase 3: naming convention enforcement

| type | convention |
|------|-----------|
| python source | snake_case |
| python test | test_ prefix |
| markdown docs | UPPER-KEBAB-CASE |
| skill files | lower-kebab dirs, SKILL.md |
| command files | UPPER-KEBAB-CASE |
| config files | lowercase |
| directories | lowercase, no spaces |

- find violations, `git mv` to correct name, update all imports and links
- for skill, agent, and hook-policy docs, preserve `.github` as canonical authority and clean stale runtime or legacy references instead of creating new parallel surfaces

### phase 4: deep nesting flattening

- find directories >5 levels deep
- find single-child directory chains
- collapse pass-through directories
- merge dirs with only 1-2 files into parent
- never flatten semantically meaningful nesting

### phase 5: legacy code archival

- files with "legacy", "old", "deprecated", "backup" in name
- dead code: functions/classes defined but never called elsewhere
- archive confirmed dead code, add TODO for deprecated-but-referenced

### phase 6: verification & report

1. `ruff check` + `ruff format` on all modified files
2. `pytest` to confirm nothing broke
3. update TOC if files moved
4. commit with `chore(cleanup): {summary}`

## output format

```markdown
# cleanup report

> date: {date}
> branch: {branch}

## summary
| action | count | files |
|--------|-------|-------|
| duplicates resolved | {n} | {list} |
| files archived | {n} | {list} |
| files renamed | {n} | {list} |
| dirs flattened | {n} | {list} |
| legacy archived | {n} | {list} |

## verification
- ruff: {pass/fail}
- tests: {passed}/{total}
```

## important constraints

- **always on a feature branch** — never main
- **checkpoint before bulk changes**
- **preserve git history** — use `git mv`
- **don't archive reference docs** — stable templates are intentionally unchanged
- **don't flatten semantic nesting** — meaningful structure stays
- **ask before deleting** — archive preferred over deletion
- **verify after every phase** — ruff + tests

## integration

- before: `/analyze` for findings
- after: `/verify`, `/toc-generate`, `/architecture-sync`

## references

- `.github/copilot-instructions.md`
- `AGENTS.md`
- `dev-doc/main/TOC.md`
