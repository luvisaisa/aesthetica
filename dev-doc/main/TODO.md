# AESTHETICA TODO

## Active Work Queue

| Status | Task | Owner note |
| --- | --- | --- |
| [NEXT] | Implement M0 native iOS project spine. | Follow `M0-IMPLEMENTATION-PLAN.md`: SwiftUI shell, SpriteKit board host, content registry, local save, debug reset, seed controls. |
| [NEXT] | Create bundled first-playable JSON content files. | Include worlds, chapters, unlock choices, and ids from `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md`; validate references at boot and in XCTest. |
| [NEXT] | Implement M1 board foundation. | 7x7 SpriteKit-rendered board backed by pure Swift board engine with data-defined dimensions. |
| [NEXT] | Add data validation for first-playable content. | Validate ids, references, objective targets, rewards, room zones, set ids, and item ids. |
| [NEXT] | Build manual QA route. | Use `QA-ACCEPTANCE-CHECKLIST.md` as the first gate. |

## Immediate Documentation Tasks

| Status | Task | Result |
| --- | --- | --- |
| [DONE] | Create repo hygiene docs. | `OVERVIEW.md`, `TOC.md`, `CURRENT-STATE.md`, `TODO.md`. |
| [DONE] | Create first-playable planning docs. | Prototype plan, architecture, schemas, first 12 levels, content list, UI flow, art direction, QA checklist. |
| [DONE] | Reflect the scope lock in routing docs. | `MVP-SCOPE.md` is the authority for counts. |
| [DONE] | Resolve pre-M0 readiness review findings. | Native iOS stack, 7x7 board, Level 5/6 onboarding, deterministic perks, chapter progression, and content naming are locked. |
| [DONE] | Create M0 implementation plan. | `M0-IMPLEMENTATION-PLAN.md` defines execution order, gates, tests, and M1 handoff. |

## Prototype Preparation Tasks

| Status | Task | Acceptance |
| --- | --- | --- |
| [DONE] | Choose app runtime and rendering approach. | Native iOS with SwiftUI shell, SpriteKit board, pure Swift modules, bundled Codable JSON, local save, and XCTest. |
| [NEXT] | Create content files from `DATA-SCHEMAS.md`. | First-playable ids match `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md`. |
| [NEXT] | Implement deterministic board engine tests. | Match detection, cascades, specials, blockers, objectives, and no-move handling covered. |
| [NEXT] | Implement save migration version `1`. | Reset and inspect flows work locally. |
| [NEXT] | Create placeholder asset kit. | Meets `ART-DIRECTION-FIRST-PLAYABLE.md` readability rules. |
| [NEXT] | Run first manual QA pass. | Checklist passes or defects are logged before prototype expansion. |

## Completed

| Status | File | Notes |
| --- | --- | --- |
| [DONE] | `AESTHETICA-CONCEPT-PLAN.md` | Product pillars, core loop, long-term world direction. |
| [DONE] | `GAME-DESIGN.md` | Core mechanics, progression, room-as-build design, economy, onboarding. |
| [DONE] | `WORLD-Y2K-MALL.md` | First world bible and Y2K visual/mechanical direction. |
| [DONE] | `ROOM-SYSTEM.md` | Room placement, active slots, set thresholds, style score. |
| [DONE] | `DECOR-SYSTEM.md` | Item schema, perks, rarity, fragments, sets, balance. |
| [DONE] | `WORLD-GUIDELINE.md` | Template for future world bibles. |
| [DONE] | `MVP-SCOPE.md` | Current first-playable and full MVP scope lock. |
| [DONE] | `OVERVIEW.md` | Repo entry overview. |
| [DONE] | `TOC.md` | Active doc index and routing. |
| [DONE] | `CURRENT-STATE.md` | Current repo readiness snapshot. |
| [DONE] | `PROTOTYPE-PLAN.md` | M0-M6 implementation-ready plan. |
| [DONE] | `TECHNICAL-ARCHITECTURE.md` | Recommended prototype architecture. |
| [DONE] | `DATA-SCHEMAS.md` | Practical first-playable data contracts. |
| [DONE] | `LEVEL-DESIGN-FIRST-12.md` | Exact first 12 Y2K Mall levels. |
| [DONE] | `M0-IMPLEMENTATION-PLAN.md` | Ordered native iOS M0 execution plan. |
| [DONE] | `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md` | Exact first-playable content list. |
| [DONE] | `UI-FLOW-FIRST-PLAYABLE.md` | Screen-by-screen flow. |
| [DONE] | `ART-DIRECTION-FIRST-PLAYABLE.md` | Prototype asset and readability direction. |
| [DONE] | `QA-ACCEPTANCE-CHECKLIST.md` | Manual QA and regression checklist. |
