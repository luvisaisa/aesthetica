---
name: fix-types-ts
description: fix typescript type errors reported by tsc --noEmit
---

# Fix Types (TypeScript)

Fix TypeScript type errors.

## Arguments

- $FILE_PATH — (optional) specific file to fix, or run on entire project

## Steps

1. Run type check to identify errors:
   ```bash
   npx tsc --noEmit 2>&1 | head -50
   ```

2. For each error:
   - Read the file and understand the type mismatch
   - Fix with proper types (no `any` unless absolutely necessary)
   - Prefer: type narrowing, type guards, generics, utility types

3. Re-run type check to verify fixes:
   ```bash
   npx tsc --noEmit
   ```

4. Report:
   ```
   [Fix Types TS] Complete
   
   Errors fixed: {count}
   Files modified:
   - {file}: {description of fix}
   
   Remaining errors: {count or "none"}
   ```

## References

Follow active repository-local TypeScript patterns and keep `/verify` as the
broader gate owner when fixes affect shared surfaces.
