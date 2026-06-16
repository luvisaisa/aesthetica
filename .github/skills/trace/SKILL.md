---
name: trace
description: trace execution path from entry point through the full call chain
---

# Trace

Trace the full execution path from an entry point through the codebase. Never modify code.

## Arguments

- `$ARGUMENTS` — entry point to trace: function name, API route (e.g., `POST /api/annotations`), or CLI command

## Phases

### Phase 1 — Identify Entry Point

Locate the starting function or route handler:
```bash
# Function entry point
grep -rn "def $ARGUMENTS" --include="*.py" src/ scripts/
# FastAPI/Flask route
grep -rn "@.*route\|@.*get\|@.*post\|@.*put\|@.*delete" --include="*.py" src/ | grep -i "$ARGUMENTS"
# CLI command
grep -rn "click.command\|@app.command\|def main\|if __name__" --include="*.py" src/ scripts/ | grep -i "$ARGUMENTS"
```

### Phase 2 — Trace Forward

Starting from the entry point, follow every function call:
1. Read the entry function body
2. For each function/method call found, locate its definition
3. Read that function, repeat recursively
4. Stop when reaching: stdlib calls, third-party library calls, or recursion depth > 10

Track at each step:
- **Function name** and **file:line**
- **Arguments passed** (data flowing in)
- **Return value** (data flowing out)
- **Branching** — if/else, match/case, try/except paths

### Phase 3 — Map Data Flow

For the primary execution path, document:
- What data enters the entry point (request body, CLI args, function params)
- How data transforms at each step (parsing, validation, mapping, aggregation)
- What data exits (response body, return value, written output)

### Phase 4 — Identify Side Effects

Flag every external interaction with a tag:
- `[DB read]` / `[DB write]` — database queries and mutations
- `[File I/O]` — file reads/writes
- `[Network]` — HTTP calls, API requests
- `[Log]` — logging statements
- `[Cache]` — cache reads/writes
- `[Event]` — signals, events, message queue publish

### Phase 5 — Visualize

Output an ASCII call tree with file:line refs and side-effect tags:

```markdown
## [Trace] {entry_point}

### Call Tree

{entry_point}()                          src/{file}.py:{line}
├── validate_input(data)                 src/validators.py:42
│   └── schema.parse(data)              src/schemas.py:88
├── service.process(validated)           src/services/core.py:55
│   ├── db.query(filter)                src/db/queries.py:23     [DB read]
│   ├── transform(rows)                 src/transform.py:67
│   │   └── normalize(row)             src/transform.py:80
│   └── cache.set(key, result)          src/cache.py:12          [Cache write]
└── build_response(result)               src/responses.py:30

### Annotations

- **Async boundaries:** {list functions that are async/await, or "none"}
- **Error handling:** {list try/except blocks and what they catch}
- **Conditional branches:** {list significant if/else paths not shown in main tree}

### Data Flow

1. **Input:** {what enters} → {type/shape}
2. **Transform:** {step} → {result type}
3. **Output:** {what exits} → {type/shape}

### Side Effects Summary

| Step | Type | Detail |
|------|------|--------|
| db.query() | DB read | {table/query description} |
| cache.set() | Cache write | {key pattern} |

### Potential Issues

- {any concerns: missing error handling, N+1 queries, unbounded loops, etc.}
```

## Rules

- **Never modify code** — read-only analysis
- Follow the **happy path** first, then note error/alternate paths in Annotations
- Include file:line for every node in the call tree
- If a call is ambiguous (dynamic dispatch, polymorphism), note all possible targets
- Cap trace depth at 10 levels — summarize deeper paths as `... ({N} more levels)`
