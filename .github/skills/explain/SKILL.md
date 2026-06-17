---
name: explain
description: structured code explanation — what, how, and why for any symbol
---

# Explain

Structured, read-only code explanation tool. Never modify code.

## Arguments

- `$ARGUMENTS` — file path, function/class name, or code concept
- Append `--brief`, `--detailed`, or `--deep` to set depth (default: detailed)

## Depth Levels

| Level | Scope |
|-------|-------|
| **brief** | 1-paragraph summary: what it does, inputs/outputs, key dependency |
| **detailed** | Full analysis: all 5 phases below |
| **deep** | Full analysis + call graph (who calls this, what this calls) + data flow diagram |

## Phases

### Phase 1 — Locate Target

Find the file, function, or class:
```bash
grep -rn "def $ARGUMENTS\|class $ARGUMENTS" --include="*.py" src/ scripts/ tests/
grep -rn "function $ARGUMENTS\|export.*$ARGUMENTS\|const $ARGUMENTS" --include="*.ts" --include="*.tsx" src/
```
If `$ARGUMENTS` is a file path, read it directly.

### Phase 2 — Read Context

Read the target file plus surrounding context:
- Imports at the top of the file — what does this depend on?
- Module-level constants or config that affect behavior
- Parent class if target is a method
- Sibling functions in the same module

### Phase 3 — Analyze

For each function/class found, determine:
- **Purpose** — single-sentence summary
- **Inputs** — parameters with types, expected ranges, defaults
- **Outputs** — return type, possible return values
- **Side effects** — DB writes, file I/O, network calls, mutations, logging
- **Error handling** — what exceptions are raised/caught, failure modes
- **Invariants** — preconditions, postconditions, assumptions

### Phase 4 — Explain

Output structured explanation:
```markdown
## [Explain] {target}

### What It Does
{1 sentence}

### How It Works
1. {step 1 — what happens first}
2. {step 2 — next operation}
3. {step N — final result}

### Why It's Designed This Way
- {design decision 1 — rationale}
- {design decision 2 — rationale}

### Key Trade-offs
- {trade-off: what was chosen over what, and why}

### Interface
- **Params:** {name: type — description} for each
- **Returns:** {type — description}
- **Raises:** {exception — when}
- **Side effects:** {list or "none"}
```

### Phase 5 — Related Code (detailed/deep only)

```bash
# Who calls this?
grep -rn "$ARGUMENTS(" --include="*.py" src/ scripts/ | grep -v "def $ARGUMENTS"
# What does this call?
# Read function body and list all function calls made
```

Output:
```markdown
### Callers
- {file}:{line} — {calling_function}

### Callees
- {function_called} — {purpose} ({file}:{line})
```

For `--deep`: build full ASCII call tree:
```
target_function()
├── helper_a()        src/utils.py:42
│   └── db.query()    src/db.py:88       [DB read]
├── validate()        src/validators.py:15
└── format_output()   src/format.py:30
```

## Rules

- **Never modify code** — read-only analysis
- Skip Phase 5 for `--brief`
- If target is ambiguous (multiple matches), list all and ask user to clarify
- Include file:line references for every symbol mentioned
