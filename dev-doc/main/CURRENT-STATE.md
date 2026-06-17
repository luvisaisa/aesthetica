# AESTHETICA Current State

## What Exists Now

The active documentation spine now contains the product, system, and first-playable planning needed before prototype implementation:

- product concept and game direction;
- Y2K Mall world bible;
- decor, room, and world guideline docs;
- first-playable MVP scope lock;
- repo hygiene docs for overview, routing, current state, and task queue;
- implementation-facing prototype plan, native iOS architecture, data schemas,
  M0 implementation plan, content list, first 12 levels, UI flow, art direction,
  and QA checklist.

No game prototype code is assumed to exist from these docs.

## What Is Planned But Not Built

The first playable still needs implementation of:

- app shell and navigation;
- data loading for worlds, chapters, future aesthetic unlock choices, levels,
  items, room zones, sets, rewards, and save data;
- swap-based match-3 board;
- legal swap, match detection, cascades, refill, win, fail, and restart behavior;
- 6 Y2K Mall tiles;
- 3 specials: Glitter Star, Mirror Ball Pop, CD Burst;
- 2 board elements: Display Glass and Checkout Zone;
- 3 objective families: collect tiles, clear blockers, capture/drop decor;
- reward, item reveal, room editor, collection, and pre-start screens;
- 12 Y2K decor items;
- 6 functional perks;
- Bubblegum Lounge set with 2/4/6 thresholds;
- local save for progress, inventory, fragments, placement, active loadout, and settings;
- chapter completion, unlocked chapter/world, and pending aesthetic unlock-choice
  state in local save;
- manual QA pass at mobile dimensions.

## Known Gaps

| Gap | Current handling |
| --- | --- |
| No implemented iOS app shell | Native iOS stack is locked in `TECHNICAL-ARCHITECTURE.md` and `IOS-M0-BUILD-LOCK.md`; M0 starts with SwiftUI, SpriteKit, pure Swift modules, bundled JSON, local save, and XCTest. |
| No implemented content pipeline | `DATA-SCHEMAS.md` defines prototype JSON-like data contracts. |
| No board implementation | `PROTOTYPE-PLAN.md` sequences board work in M1 and M2. |
| No room implementation | `PROTOTYPE-PLAN.md` sequences room work in M4. |
| No QA history | `QA-ACCEPTANCE-CHECKLIST.md` defines the first manual gate. |
| No event/live-ops build | Out of first playable; defer until after M6 or later MVP expansion. |
| No monetization or backend | Explicitly out of first playable. |

## Prototype Readiness

The repo is ready for first-playable implementation planning. It is not yet ready to claim a playable build.

Ready:

- scope counts are locked by `MVP-SCOPE.md`;
- first playable board size is locked to 7x7;
- progression model is locked to 12-level chapters with future player-selected
  aesthetic unlock choices;
- native iOS architecture is locked for first playable;
- implementation sequence is defined in `PROTOTYPE-PLAN.md`;
- technical boundaries are defined in `TECHNICAL-ARCHITECTURE.md`;
- M0 build constraints are defined in `IOS-M0-BUILD-LOCK.md`;
- M0 execution order and acceptance gates are defined in
  `M0-IMPLEMENTATION-PLAN.md`;
- content and schemas are defined enough for first implementation;
- manual QA criteria are explicit.

Not ready:

- no code implementation has been started in this documentation pass;
- no runnable native iOS app shell has been verified;
- no automated tests exist for board or data contracts unless added later;
- no asset pack exists beyond placeholder rules.
