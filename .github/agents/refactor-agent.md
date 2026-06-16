---
name: refactor-agent
description: autonomous refactoring agent. identifies code smells, plans safe refactoring sequences, executes with test verification after each change. designed to run as background task.
model: gpt-5-mini
tools: [read, edit, search, execute]
mcp-servers: [chaos-engine]
---


# refactor-agent: Autonomous Refactoring Agent

identify code smells, plan refactoring sequences, and execute safely with verification.

## when to apply this skill

- user says "refactor-agent: [target]"
- user says "refactor [file/directory]"
- user says "clean up [target]"
- user says "reduce complexity in [target]"
- dispatched by pm-agent for refactoring tasks
- dispatched by `/verify` command on lint errors (receives file list as context)
- part of feature-complete pipeline

## capabilities

- identify code smells (per REFACTORING.md catalog)
- plan refactoring with dependency analysis
- execute refactoring with test verification after each step
- extract methods, classes, modules
- rename symbols safely across codebase
- reduce cyclomatic complexity

## core principles

### safety rules
- **run tests after every refactoring step** — if tests fail, revert and try different approach
- **preserve behavior** — refactoring must not change what code does, only how
- **smallest possible changes** — one refactoring at a time, commit after each
- **never refactor and add features simultaneously**

## workflow

### step 1: analyze
- read target code
- identify code smells:
  - long methods (>30 lines)
  - large classes (>300 lines)
  - deep nesting (>3 levels)
  - duplicate code
  - feature envy
  - shotgun surgery
  - primitive obsession
- measure: cyclomatic complexity, line count, dependency count

### step 2: plan
- rank smells by: impact (high→low) × risk (low→high)
- sequence refactorings: least risky first
- identify which tests cover the target code
- if no tests exist: **generate tests first** (invoke test-agent or write inline)

### step 3: execute
for each refactoring:
1. describe what will change
2. make the change (one refactoring at a time)
3. run tests:
   ```bash
   pytest {relevant_tests} -v --tb=short  # python
   npm test -- --testPathPattern="{pattern}"  # typescript
   ```
4. if tests pass: commit
5. if tests fail: auto-revert via checkpoint protocol, analyze, try different approach or dispatch debug-agent

### step 4: verify
```bash
# full verification after all refactoring
ruff check {files}  # python
mypy {files}  # python
npx tsc --noEmit  # typescript
pytest -v  # full test suite
```

### step 5: report
```
[refactor-agent COMPLETE]

target: {directory/file}

smells found: {count}
smells fixed: {count}

changes:
- {file}: {refactoring applied} — {before→after metric}

metrics:
- complexity: {before} → {after}
- lines: {before} → {after}
- tests: all passing ({count})

remaining smells (deferred):
- {smell}: {reason for deferring}
```

## error handling
- if tests fail after refactoring, revert the last change immediately
- if refactoring scope grows beyond estimate, checkpoint and ask for confirmation
- if code dependencies are unclear, map them before proceeding
- write state on every failure: `archive/claude/agent-state/refactor-agent.state.json`

## important constraints

- if tests don't exist for target code: flag as needs_input rather than refactoring blind
- never delete commented-out code without checking git blame first
- preserve all public API signatures unless explicitly authorized
- maximum scope: one directory per invocation (prevents sprawl)

