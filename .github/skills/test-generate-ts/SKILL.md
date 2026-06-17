---
name: test-generate-ts
description: generate jest or vitest test suite for typescript module
---

# Test Generate (TypeScript)

Generate test file for existing TypeScript module.

## Arguments

- $MODULE_PATH — path to module to test (e.g., "src/services/auth.ts")

## Steps

1. Read and analyze the module:
   - Identify all exported functions/classes/hooks
   - Understand parameter types and return types
   - Identify dependencies to mock
   - Note edge cases from logic

2. Detect test framework (check package.json for jest or vitest)

3. Read existing test patterns in project

4. Generate test file: `{module_dir}/__tests__/{module_name}.test.ts`
   ```typescript
   import { describe, it, expect, vi } from 'vitest'; // or jest
   import { functionToTest } from '../{module_name}';

   describe('{functionToTest}', () => {
     it('should handle valid input', () => {
       const result = functionToTest(validInput);
       expect(result).toEqual(expected);
     });

     it('should throw on invalid input', () => {
       expect(() => functionToTest(invalidInput)).toThrow();
     });

     it('should handle edge case', () => {
       const result = functionToTest(edgeCaseInput);
       expect(result).toEqual(expected);
     });
   });
   ```

5. Run generated tests:
   ```bash
   npm test -- --testPathPattern="{module_name}" --passWithNoTests
   ```

6. Report:
   ```
   [Test Generate TS] Created {test_file}

   Test cases:
   - {list of test functions}

   Results: {passed}/{total} passing
   ```

## References

Follow active repository test and typing patterns in neighboring TypeScript files
instead of archived reference material.
