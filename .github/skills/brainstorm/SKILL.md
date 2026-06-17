---
name: brainstorm
description: divergent thinking facilitator — explore approaches for a problem with structured ideation
---

# Brainstorm

Structured divergent thinking facilitator. Breaks a problem into facets, generates multiple approaches per facet using lateral thinking techniques, then synthesizes ranked recommendations.

## Workflow

### Phase 1 — Problem Decomposition

Break the topic into 3–5 distinct facets or sub-problems:

1. Gather project context from `dev-doc/main/ARCHITECTURE.md` and `dev-doc/main/CURRENT-STATE.md`.
2. Identify the core tension or decision the topic presents.
3. Decompose into orthogonal facets (e.g., data model, UX, performance, security, maintainability).
4. List each facet with a one-line rationale.

### Phase 2 — Divergent Exploration

For **each facet**, generate 5+ approaches using lateral thinking:

- **Analogy** — how do other domains solve this?
- **Inversion** — what if we did the opposite?
- **Combination** — merge two unrelated ideas.
- **Constraint removal** — unlimited time/resources approach.
- **First principles** — strip assumptions, rebuild.

Each approach: name, 1-2 sentence description, key insight.

### ⏸ CHECKPOINT after Phase 2

Present all facets and approaches. Ask the user which facets matter most and whether to drop or deepen any approaches before scoring.

### Phase 3 — Trade-off Matrix

Build a comparison matrix for top approaches:

| Approach | Feasibility (1-5) | Effort (1-5) | Impact (1-5) | Novelty (1-5) | Risk | Notes |
|----------|-------------------|--------------|--------------|---------------|------|-------|

Weighted score: feasibility×2 + impact×3 + novelty×1 - effort×1 - risk×1.

### Phase 4 — Synthesis & Recommendations

Top 3 ranked recommendations, each with: score, rationale, concrete approach, first step, risk mitigation. Plus one **wild card** unconventional option.

## Output Format

Structured markdown with: facet list → approaches table → trade-off matrix → ranked recommendations.

## Examples

- `/brainstorm how should we structure the auth system`
- `/brainstorm approaches for reducing API latency`
- `/brainstorm database schema options for multi-tenancy`
