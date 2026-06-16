---
name: document
description: update the owning canonical documentation surface with docs-agent alignment and stage-8 closeout discipline
---

# Document

Update the owning canonical documentation surface for the requested code,
workflow, API, or architecture change.

## Arguments

- `$TARGET` — file, directory, surface, or topic to document

## Workflow

1. Identify the owning canonical surface before editing:
   - workflow skills or agents: `.github/skills/` or `.github/agents/`
   - workflow baseline: `dev-doc/plans/active/qa-audit/circular-workflow-baseline.md`
   - living docs: `dev-doc/main/ARCHITECTURE.md`, `CURRENT-STATE.md`,
     `ROADMAP.md`, `COMMAND-TOC.md`, `ONBOARDING.md`, `README.md`
2. Use `docs-agent` when the work spans multiple documentation surfaces or needs
   stage-8 closeout coordination.
3. Update canonical `.github` or `dev-doc/main/` surfaces first; treat
   `.codex/` and `.agents/skills/` as follow-up overlays only.
4. If workflow behavior changed, keep the retained circular loop, retained agent
   ownership, and canonical hook model aligned.
5. Refresh inventory-only docs such as `dev-doc/main/TOC.md` only when file
   additions or removals require it.
6. Mark unresolved runtime, ownership, or release-approval gaps as
   `REQUIRES INSPECTION`.

## Output

```text
[DOCUMENT]
target: {target}
owner: {docs-agent | direct doc update}

updated:
- {path} — {why it changed}

closeout:
- stage: {current stage}
- additional sync: {none | sprint | sprint-full | toc-generate}

requires inspection:
- {item or none}
```
