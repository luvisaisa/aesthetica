---
name: new-context
description: create react context provider with typescript types and consumer hook
---

# New Context

Create React context provider with TypeScript types and a consumer hook.

## Arguments

- $CONTEXT_NAME — context name (e.g., "Auth", "Theme", "Cart")
- $DESCRIPTION — what the context provides

## Steps

1. Read existing contexts to understand project patterns

2. Create context file: `src/contexts/{ContextName}Context.tsx`
   ```tsx
   'use client';

   import {
     createContext,
     useContext,
     useState,
     type ReactNode,
   } from 'react';

   interface {ContextName}ContextValue {
     // context state and actions
   }

   const {ContextName}Context = createContext<{ContextName}ContextValue | null>(null);

   interface {ContextName}ProviderProps {
     children: ReactNode;
   }

   export function {ContextName}Provider({ children }: {ContextName}ProviderProps) {
     // state and logic

     return (
       <{ContextName}Context.Provider value={{}}>
         {children}
       </{ContextName}Context.Provider>
     );
   }

   export function use{ContextName}(): {ContextName}ContextValue {
     const context = useContext({ContextName}Context);
     if (!context) {
       throw new Error('use{ContextName} must be used within a {ContextName}Provider');
     }
     return context;
   }
   ```

3. Run type check:
   ```bash
   npx tsc --noEmit
   ```

4. Report created files

## References

Follow existing repository-local context patterns in nearby files and tests
instead of relying on archived reference material.
