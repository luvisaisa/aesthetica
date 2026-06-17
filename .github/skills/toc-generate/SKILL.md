---
name: toc-generate
description: generate or update table of contents for entire project (master TOC + file-level headers)
---

# TOC-Generate

Generate or refresh the canonical repository TOC.

## Steps

1. Read the canonical generator:
   - `scripts/tools/generators/toc_generate.py`
2. Refresh `dev-doc/main/TOC.md` for the active repository or requested subtree.
3. Validate that referenced paths still exist.
4. Remove stale TOC entries when the underlying files are gone.
5. If command, skill, agent, or hook-policy surfaces changed, review `dev-doc/main/COMMAND-TOC.md` as the merged routing index.
6. Report the scope, files indexed, and any `REQUIRES INSPECTION` items.

## Output

```text
[TOC-GENERATE]
target: {repo or subtree}
toc: dev-doc/main/TOC.md
indexed: {count}
removed stale entries: {count}
requires inspection:
- {item or none}
```

## Notes

- This command reads the entire project — it may take a while on large codebases
- do not introduce alternate TOC files or file-level TOC header systems unless the active repo model explicitly requires them
- keep hook-policy ownership in `.github/hooks/*`; TOC updates should not reassign canonical authority to runtime surfaces
