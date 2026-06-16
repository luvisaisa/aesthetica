# AESTHETICA Prototype Plan

## Purpose

This is the implementation-ready plan for moving from documentation to the first playable. It does not authorize prototype coding by itself; it defines the order, dependencies, outputs, and checks for when coding begins.

`MVP-SCOPE.md` remains the scope lock. The first playable is Y2K Mall Floor 1:
12 levels with one room, 12 decor items, 6 perks, 1 set, local save, and no live
services.

M0 targets native iOS: SwiftUI app shell, SpriteKit board surface, pure Swift
rules modules, bundled Codable JSON content, local save, and XCTest.

## Milestone Order

### M0 - Project Spine

Goal: create a runnable native iOS shell that can host data-driven gameplay.

Dependencies:

- stack decision recorded in `IOS-M0-BUILD-LOCK.md`;
- Xcode target and Swift module structure;
- bundled content folder convention.

Tasks:

- create SwiftUI app shell and navigation route placeholders;
- create SpriteKit board host placeholder with a 7x7 first-playable layout contract and data-defined dimensions;
- define Codable content loaders for worlds, chapters, aesthetic unlock choices, tiles, levels, items, perks, sets, rewards, room zones, and save defaults;
- add local save service with reset and inspect functions;
- add chapter completion, unlocked chapter/world, and pending unlock-choice state to save version `1`;
- add deterministic random seed support for board tests and debug play;
- add placeholder Y2K visual kit references.

Outputs:

- bootable native iOS app entry point;
- content registry;
- local save model version `1`;
- debug reset route or control.

Acceptance:

- app boots to Y2K Mall entry point;
- content data can be changed without editing board logic;
- Y2K Mall Floor 1 can be represented as a 12-level chapter;
- future same-aesthetic and player-selected aesthetic unlock choices validate as data;
- save reset and save inspect work locally;
- missing content references fail loudly during development.
- minimum XCTest targets are present for content validation and save version `1`.

### M1 - Match-3 Board

Goal: prove the base board is playable and readable.

Dependencies:

- M0 content registry;
- tile definitions from `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md`;
- level data for Levels 1-3.

Tasks:

- implement pure Swift board grid, legal swap validation, match detection, clears, gravity, refill, cascades, and move counter;
- implement SpriteKit swap input and board presentation;
- add Level 1 through Level 3;
- add score and Style Stars accumulation;
- add fail and retry state.

Outputs:

- playable match-3 board;
- 6 tile ids in use;
- first 3 levels.

Acceptance:

- illegal swaps are rejected clearly;
- cascades resolve deterministically;
- player can complete Levels 1-3 without debug controls;
- tiles remain readable at target phone dimensions.

### M2 - Specials And Objectives

Goal: add first satisfaction layer and objective tracking.

Dependencies:

- M1 board engine;
- level data for Levels 4-6.

Tasks:

- implement Glitter Star row/column clear;
- implement Mirror Ball Pop area clear;
- implement CD Burst color clear;
- implement collect-tile and clear-blocker objective counters;
- implement Display Glass with hit state;
- add objective tray and win condition checks.

Outputs:

- three specials;
- Display Glass;
- objective system;
- Levels 4-6.

Acceptance:

- each special can be created and activated;
- objectives update immediately after matches, specials, and cascades;
- level success depends on objective completion;
- objective tray shows remaining work before each move.

### M3 - Decor Capture And Rewards

Goal: connect board play to decor collection.

Dependencies:

- M2 objective system;
- reward and item schemas;
- level data for Levels 7-9.

Tasks:

- implement capture/drop object;
- implement Checkout Zone;
- implement capture/drop objective family;
- implement fragment and full-item rewards;
- implement reward screen and item reveal card;
- persist won fragments and item ownership.

Outputs:

- captured board object flow;
- reward data resolution;
- item reveal;
- Levels 7-9.

Acceptance:

- at least one decor object can be captured from a board;
- reward flow names the captured item or fragment;
- full captures require a win unless reward data marks partial progress;
- fragments persist after restart.

### M4 - Room Loop

Goal: prove captured decor becomes room progression.

Dependencies:

- M3 inventory and reward persistence;
- 6 room zones from `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md`;
- 6 perk definitions.

Tasks:

- implement Y2K lounge shell;
- implement authored zones and subslots;
- implement item placement and removal;
- implement active loadout with 2 normal slots;
- implement effect pipeline from active perks to level setup and board events;
- add pre-level room power summary;
- add Levels 10-12.

Outputs:

- working room editor;
- active loadout;
- six functional perks;
- Levels 10-12.

Acceptance:

- newly earned decor can be placed;
- active perks visibly affect later levels;
- invalid placement is prevented;
- pre-start screen shows active powers.

### M5 - Set And Replay

Goal: prove early collection motivation.

Dependencies:

- M4 placement and active loadout;
- Bubblegum Lounge set data;
- level replay support.

Tasks:

- implement Bubblegum Lounge 2/4/6 thresholds;
- implement style score from item and set data only;
- implement replay rewards for completed levels;
- implement rating star improvement;
- implement collection screen states for owned, locked, and fragment progress.

Outputs:

- set threshold logic;
- style score;
- replay loop;
- collection screen.

Acceptance:

- placing set items changes set progress and style score;
- replaying levels produces useful fragment, Style Stars, or rating progress;
- collection screen explains missing items through sources;
- no set bonus requires payment, ads, or backend services.

### M6 - Chapter Map Expansion

Goal: scale the proven slice toward the first chapter-map expansion after first playable acceptance.

Dependencies:

- accepted first playable;
- content production plan;
- QA baseline.

Tasks:

- add Y2K Mall Floor 2 content;
- add the first new-aesthetic Chapter 1 choice path when content production is approved;
- add Gift Wrap and Security Tag;
- expand to 30 decor items;
- add second named set;
- expand active slots to 3 by late World 1;
- implement Plasma TV fragment milestones and fixed-Glitter-Star prototype effect;
- add lightweight event prototype using existing systems;
- add static room-card showcase preview if retained.

Outputs:

- first chapter-map expansion candidate.

Acceptance:

- the player can continue into Y2K Mall Floor 2 or a chosen new aesthetic Chapter 1 without debug intervention;
- systems reuse existing schemas and pipelines;
- Plasma TV progress is visible but not mandatory;
- event prototype is not one-off code.

## Cross-Milestone Rules

- Do not add extra worlds during first playable.
- Do not implement playable post-Floor-1 chapters during first playable; only
  represent future chapter and aesthetic unlock state in data.
- Do not add monetization, account systems, cloud save, or live events.
- Keep Y2K content data-driven enough for future worlds.
- Prefer deterministic tests for board and reward behavior.
- Treat readability defects as gameplay defects.
- Keep SwiftUI/SpriteKit presentation separate from pure Swift gameplay rules.
