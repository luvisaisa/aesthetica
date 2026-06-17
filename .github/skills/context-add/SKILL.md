---
name: context-add
description: add a context entry to the knowledge database
---

# Context Add — Knowledge Entry Command

Add a structured entry to the project knowledge database.

## Arguments

`$ARGUMENTS` = content, topic, or file path to add as a knowledge entry.

## Steps

### 1. Parse Input

Detect what the user provided:
- **File path** — if matches an existing file, read and extract key patterns/decisions
- **Prefixed topic** — if starts with `decision:`, `convention:`, `pattern:`, use as category hint
- **Raw content** — treat as entry body; infer title from first sentence

### 2. Categorize

Auto-detect category from content. Valid categories:
`architecture`, `best-practice`, `decision`, `testing`, `security`, `framework`,
`data`, `process`, `agent-pattern`, `plan`, `research`, `feature-spec`, `general`

If uncertain, default to `general`.

### 3. Extract Metadata

- **Title**: Short descriptive title (max 80 chars), inferred if not explicit
- **Tags**: 2-5 relevant keywords (e.g., `python`, `auth`, `database`)
- **Source**: File path with line range, or `user-input`

### 4. Add to Database

```bash
python3 scripts/context_commands.py add \
  --category "<detected_category>" \
  --title "<title>" \
  --content "<full_content>" \
  --tags "<tag1>,<tag2>,<tag3>" \
  --source "<source_reference>"
```

### 5. Confirm Entry

```
[Context Add] ✓ Added "<title>" to <category>
  ID: ctx-abc123 | Tags: python, auth, fastapi | Source: user-input
```

## Error Handling

- Missing `context_commands.py`: report and suggest `/context-sync`
- Invalid category: fall back to `general` with warning
- Empty content: prompt user with usage example
