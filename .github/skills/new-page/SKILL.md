---
name: new-page
description: create next.js app router page with metadata, loading state, and error boundary
---

# New Page

Create Next.js App Router page with metadata, loading, and error boundary.

## Arguments

- $ROUTE_PATH — route path (e.g., "dashboard", "settings/profile")
- $PAGE_TITLE — page title for metadata

## Steps

1. Read existing pages to understand project patterns:
   - Layout structure
   - Metadata conventions
   - Server vs client component usage

2. Create page files at `app/{route_path}/`:

   **page.tsx:**
   ```tsx
   import type { Metadata } from 'next';

   export const metadata: Metadata = {
     title: '{PageTitle}',
   };

   export default async function {PageName}Page() {
     return (
       <main>
         <h1>{PageTitle}</h1>
       </main>
     );
   }
   ```

   **loading.tsx:**
   ```tsx
   export default function Loading() {
     return <div>Loading...</div>;
   }
   ```

   **error.tsx:**
   ```tsx
   'use client';

   export default function Error({
     error,
     reset,
   }: {
     error: Error & { digest?: string };
     reset: () => void;
   }) {
     return (
       <div>
         <h2>Something went wrong</h2>
         <button onClick={() => reset()}>Try again</button>
       </div>
     );
   }
   ```

3. Run type check:
   ```bash
   npx tsc --noEmit
   ```

4. Report created files
