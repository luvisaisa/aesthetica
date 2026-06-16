---
applyTo: "**/*.ts,**/*.tsx"
---

# TypeScript / React Code Review — CHAOS-AI Web UI

## Stack

- Next.js 16 (App Router, Turbopack), React 19, TypeScript 5
- UI: shadcn/ui v4, Tailwind CSS v4, Lucide icons
- Testing: Vitest 3 (NOT v4 — blocked by Windows Application Control), Testing Library
- Package manager: npm

## Critical Review Checks

### Security
- Never hardcode API keys, tokens, or secrets. Use `NEXT_PUBLIC_*` env vars only for non-sensitive config.
- Sanitize any user-provided content before rendering. Flag `dangerouslySetInnerHTML` unless explicitly justified.
- WebSocket URLs must come from environment config (`NEXT_PUBLIC_MCP_SERVER_URL`), never hardcoded.

### TypeScript Strictness
- All exports must have explicit type annotations.
- No `any` types — use `unknown` and narrow with type guards.
- Prefer `interface` for object shapes, `type` for unions/intersections.
- Use `satisfies` operator where appropriate for type narrowing with inference.
- Avoid type assertions (`as X`) — prefer type guards or discriminated unions.

### React / Next.js Patterns
- Server Components by default. Only add `"use client"` when the component needs browser APIs, hooks, or event handlers.
- Use `React.use()` or `async` server components for data fetching — not `useEffect` for initial data loads.
- All interactive components must have keyboard accessibility (onKeyDown handlers alongside onClick).
- Images: use `next/image` with explicit `width`/`height` or `fill`. Flag raw `<img>` tags.
- Links: use `next/link`. Flag raw `<a>` tags for internal navigation.

### Component Conventions
- File naming: `kebab-case.tsx` for components, `kebab-case.ts` for utilities.
- One component per file. Co-located types at the top of the file.
- Props interface named `{ComponentName}Props`.
- Prefer composition over prop drilling — use React Context for shared state.

### State Management
- MCP connection state lives in `MCPProvider` context (`src/lib/mcp-context.tsx`).
- Page-local state: `useState` / `useReducer`. No global state libraries.
- Avoid `useEffect` for derived state — compute inline or use `useMemo`.

### shadcn/ui Specifics
- `SidebarMenuButton` does NOT support `asChild` — wrap `Link` around the button instead.
- `lucide-react`: `Timeline` icon does not exist — use `Clock` or `Activity`.
- Always import shadcn components from `@/components/ui/*`, not from radix directly.

### Test Conventions
- Test files: `__tests__/*.test.ts` or `__tests__/*.test.tsx`.
- Use `@testing-library/react` with `screen` queries.
- Prefer `getByRole` > `getByLabelText` > `getByText` for accessible queries.
- When elements appear multiple times (e.g., Card titles), use `getAllByText` or scope with `within`.

### What NOT to Flag
- Tailwind class ordering — not enforced in this project.
- Missing Prettier — project does not use Prettier.
- CSS-in-JS patterns — project uses Tailwind only.
- No emojis in source code — use ASCII markers.
