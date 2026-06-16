# AESTHETICA Active Documentation Index

## Active Docs

| File | Purpose |
| --- | --- |
| `AESTHETICA-CONCEPT-PLAN.md` | High-level product promise, pillars, long-term world lineup, and monetization direction. |
| `ART-DIRECTION-FIRST-PLAYABLE.md` | Practical prototype asset rules for Y2K Mall board, room, UI, VFX, cards, and placeholders. |
| `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md` | Exact first-playable content list: tiles, specials, board elements, decor, perks, set, zones, and rewards. |
| `CURRENT-STATE.md` | Snapshot of what exists, what is not built, known gaps, and prototype readiness. |
| `DATA-SCHEMAS.md` | Prototype data shapes for worlds, levels, board objects, items, rooms, rewards, and save data. |
| `DECOR-SYSTEM.md` | Decor item model, rarity, perks, drops, fragments, sets, upgrades, and balance guardrails. |
| `GAME-DESIGN.md` | Core gameplay, progression, economy, onboarding, balance, and MVP design target. |
| `IOS-M0-BUILD-LOCK.md` | Native iOS M0 stack, deliverables, layout, content files, save approach, tests, and out-of-scope rules. |
| `LEVEL-DESIGN-FIRST-12.md` | Exact first 12 Y2K Mall Floor 1 levels with boards, objectives, rewards, tutorial beats, and unlocks. |
| `M0-IMPLEMENTATION-PLAN.md` | Ordered execution plan for creating the native iOS M0 project spine and validation gates. |
| `MVP-SCOPE.md` | Current scope lock for first playable and full MVP. Use this when counts conflict. |
| `OVERVIEW.md` | Concise project overview, current product direction, MVP target, and next-read routing. |
| `PROTOTYPE-PLAN.md` | One-shot implementation-ready plan from documentation to first playable, M0 through M6. |
| `QA-ACCEPTANCE-CHECKLIST.md` | Manual QA and regression checklist for first playable behavior and readability. |
| `ROOM-SYSTEM.md` | Room placement, active loadouts, set thresholds, style score, and room progression. |
| `TECHNICAL-ARCHITECTURE.md` | Recommended prototype module boundaries, persistence, effect pipeline, and test strategy. |
| `TODO.md` | Active work queue, completed documentation section, and next prototype preparation steps. |
| `UI-FLOW-FIRST-PLAYABLE.md` | First-time and replay screen flow from chapter map through board, rewards, room, and collection. |
| `WORLD-GUIDELINE.md` | Template for future aesthetic world bibles. Not a first-playable implementation target. |
| `WORLD-Y2K-MALL.md` | First-world bible for Y2K Mall visuals, tiles, blockers, room, decor, sets, events, and progression. |

## Recommended Routing

| Task | Start With | Then Read |
| --- | --- | --- |
| Understand the product | `OVERVIEW.md` | `AESTHETICA-CONCEPT-PLAN.md`, `GAME-DESIGN.md` |
| Check current scope | `MVP-SCOPE.md` | `CURRENT-STATE.md`, `TODO.md` |
| Start M0 implementation | `M0-IMPLEMENTATION-PLAN.md` | `IOS-M0-BUILD-LOCK.md`, `TECHNICAL-ARCHITECTURE.md`, `DATA-SCHEMAS.md` |
| Plan first-playable work | `PROTOTYPE-PLAN.md` | `M0-IMPLEMENTATION-PLAN.md`, `IOS-M0-BUILD-LOCK.md`, `TECHNICAL-ARCHITECTURE.md`, `DATA-SCHEMAS.md` |
| Implement board logic | `TECHNICAL-ARCHITECTURE.md` | `M0-IMPLEMENTATION-PLAN.md`, `IOS-M0-BUILD-LOCK.md`, `DATA-SCHEMAS.md`, `LEVEL-DESIGN-FIRST-12.md` |
| Implement content | `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md` | `LEVEL-DESIGN-FIRST-12.md`, `WORLD-Y2K-MALL.md` |
| Implement room systems | `ROOM-SYSTEM.md` | `DATA-SCHEMAS.md`, `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md` |
| Implement UI flow | `UI-FLOW-FIRST-PLAYABLE.md` | `ART-DIRECTION-FIRST-PLAYABLE.md`, `QA-ACCEPTANCE-CHECKLIST.md` |
| Validate a playable build | `QA-ACCEPTANCE-CHECKLIST.md` | `MVP-SCOPE.md`, `CURRENT-STATE.md` |
| Design future worlds | `WORLD-GUIDELINE.md` | `GAME-DESIGN.md`, `WORLD-Y2K-MALL.md` |

## Scope Notes

- `MVP-SCOPE.md` owns first-playable counts.
- The first playable is documentation-ready but not yet implemented.
- Event, monetization, social, cloud, and additional-world work is deferred.
- `WORLD-GUIDELINE.md` is a reusable template, not active Y2K implementation scope.
