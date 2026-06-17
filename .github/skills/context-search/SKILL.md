---
name: context-search
description: search the knowledge database using full-text search
---

# Context Search — Knowledge Database Query

Search the project knowledge database using full-text search with optional filters.

## Arguments

`$ARGUMENTS` = search query with optional inline filters.

Examples:
- `/context-search authentication`
- `/context-search fastapi patterns category:framework`
- `/context-search "JWT token refresh" category:security limit:20`

## Steps

### 1. Parse Query

Extract from `$ARGUMENTS`:
- **Keywords**: All terms not matching a filter pattern
- **Category filter**: `category:<value>` if present
- **Limit**: `limit:<N>` if present, default `10`

### 2. Execute Search

```bash
# Basic search
python3 scripts/context_commands.py search --query "<keywords>" --limit <N>

# With category filter
python3 scripts/context_commands.py search --query "<keywords>" --category "<category>" --limit <N>
```

### 3. Display Results

```
[Context Search] "<query>" — <N> results found

  #  | Score | Category      | Title                          | Snippet
  ---|-------|---------------|--------------------------------|----------------------------------
  1  | 0.95  | security      | JWT Authentication Pattern     | Use refresh tokens with 15min...
  2  | 0.82  | framework     | FastAPI Auth Middleware         | Dependency injection for auth...
```

### 4. Handle No Results

If zero results:
- Suggest broader terms
- List available categories
- Suggest `/context-sync` if DB might be stale

```
[Context Search] No results for "<query>"
  Try: broader terms, different keywords, or /context-sync to refresh the database
```

## Error Handling

- Missing DB: `[Context Search] ✗ Knowledge DB not initialized — run /context-sync`
- Empty query: show usage example
