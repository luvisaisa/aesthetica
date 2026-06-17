---
name: new-route-handler
description: create next.js route handler with request validation and error handling
---

# New Route Handler

Create Next.js App Router route handler with validation and error handling.

## Arguments

- $ROUTE_PATH — api route path (e.g., "api/users", "api/posts/[id]")
- $METHODS — HTTP methods to implement (e.g., "GET POST", "GET PUT DELETE")

## Steps

1. Read existing route handlers for project patterns

2. Create route handler: `app/{route_path}/route.ts`
   ```tsx
   import { NextRequest, NextResponse } from 'next/server';

   export async function GET(request: NextRequest) {
     try {
       // implementation
       return NextResponse.json({ data: [] });
     } catch (error) {
       console.error('[GET {route_path}]', error);
       return NextResponse.json(
         { error: 'Internal server error' },
         { status: 500 }
       );
     }
   }

   export async function POST(request: NextRequest) {
     try {
       const body = await request.json();
       // validate body
       // implementation
       return NextResponse.json({ data: body }, { status: 201 });
     } catch (error) {
       console.error('[POST {route_path}]', error);
       return NextResponse.json(
         { error: 'Internal server error' },
         { status: 500 }
       );
     }
   }
   ```

3. Run type check:
   ```bash
   npx tsc --noEmit
   ```

4. Report created files

## References

Follow existing repository-local route-handler patterns and validation approaches
in neighboring active code instead of archived reference material.
