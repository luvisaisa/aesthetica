---
name: getting-started
description: guided walkthrough for new users — first 10 minutes with the canonical CHAOS workflow surfaces
---

# Getting Started

First 10 minutes guided walkthrough for new users.

## Steps

1. **Verify the canonical surfaces**
   ```
   Confirm the active repository surfaces:
   - .github/skills/ exists
   - .github/agents/ exists
   - AGENTS.md exists
   - dev-doc/main/TOC.md exists
   ```

2. **Check optional runtime overlays**
   ```
   If .codex/ or .agents/skills/ exist, treat them as runtime overlays.
   The canonical instruction surface is still .github/.
   ```

3. **Read the command catalog**
   ```
   /help
   ```
   Use it to see the current skill categories and common entry points.

4. **Run a baseline check**
   ```
   /verify
   ```
   This should run the smallest existing verification the repo supports.

5. **Pick the next route**
   Pick one based on your situation:

   | Situation | Say This |
   |-----------|----------|
   | Scoping non-trivial work | "plan this" |
   | Adding a feature | "implement [feature name]" |
   | Reviewing existing code | "audit project" |

6. **Report**
   ```
   [Getting Started Complete]

   Setup verified:
   - Commands: {count} available
   - Skills: {list}
   - Runtime overlays: {present/absent}

   Recommended next step: {based on project state}
   ```

## Tips

- Use `/checkpoint` when you want to pause and review progress
- Commands work best when you provide specific file paths or descriptions
- Start from `.github/`, `AGENTS.md`, and `dev-doc/main/TOC.md`
