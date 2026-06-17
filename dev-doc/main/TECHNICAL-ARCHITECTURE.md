# AESTHETICA Technical Architecture

## Purpose

This document locks the prototype architecture for the native iOS first
playable. It is implementation-facing and intentionally limited to the scope in
`MVP-SCOPE.md`.

## Platform Lock

The first playable targets native iOS.

Approved stack:

- SwiftUI for the app shell, navigation, menus, reward, room, and collection
  screens.
- SpriteKit for the match-3 board surface, touch interaction, tile motion, and
  board VFX.
- Pure Swift modules for board rules, objectives, rewards, effects, inventory,
  room placement, content validation, and save logic.
- Bundled Codable JSON for prototype content.
- Local file-backed JSON save for progression, inventory, room state, active
  loadout, tutorial flags, and debug seed. UserDefaults is acceptable for simple
  settings.
- XCTest for deterministic board, data, reward, room, effect, and save tests.

React is not the default for this prototype. The first risk is native iPhone
feel: board readability, touch latency, animation timing, local persistence, and
deterministic rules under XCTest. A cross-platform shell can be reconsidered
after the first playable proves the core loop.

## Architecture Goals

- Keep match-3 logic separate from Y2K Mall presentation.
- Keep content in data definitions, not scattered conditionals.
- Represent chapters, same-aesthetic continuation, and future aesthetic unlock
  choices in data without implementing extra first-playable worlds.
- Make room perks flow through a clear effect pipeline.
- Persist all first-playable progress locally.
- Support deterministic tests for board, objectives, rewards, and save migration.
- Avoid backend, monetization, live-ops, and social dependencies.

## App Shell

Recommended shell layers:

| Layer | Responsibility |
| --- | --- |
| SwiftUI app bootstrap | Load content registry, save data, settings, and initial route. |
| SwiftUI navigation | World map, pre-start, board, reward, item reveal, room editor, collection. |
| SwiftUI presentation | Screen components, responsive layout, placeholder assets outside the board. |
| SpriteKit board scene | Board rendering, touch input, tile motion, board VFX, and scene timing. |
| Pure Swift services | Board engine, objective resolution, reward resolver, room effect pipeline. |
| Persistence | Local JSON save read, write, migration, reset, and debug inspect. |

The app should boot into Y2K Mall because no other world is in first playable.

## Board Engine

The board engine should be a pure Swift module with explicit inputs and outputs.
SpriteKit renders board state and animations; it does not own match rules.

Responsibilities:

- initialize grid from level seed and tile pool;
- validate adjacent swaps;
- detect matches;
- create specials from match shapes;
- resolve clears, blockers, specials, cascades, gravity, and refill;
- emit events for objectives, scoring, captures, rewards, and effects;
- detect win, fail, no-move, and reshuffle states.

Keep out of the board engine:

- screen rendering;
- room UI;
- inventory ownership;
- save writes;
- hardcoded Y2K visual assets.

## Content Data

Use a Codable content registry with these top-level groups:

- `worlds`;
- `chapters`;
- `aestheticUnlockChoices`;
- `tiles`;
- `specials`;
- `boardElements`;
- `levels`;
- `objectives`;
- `decorItems`;
- `perks`;
- `sets`;
- `roomZones`;
- `rewardTables`.

Every id referenced by a chapter, unlock choice, level, reward, item, set, or
zone must be validated on load.

## Save System

Use local persistence for first playable.

Save domains:

- schema version;
- settings;
- level progress;
- chapter completion and unlock state;
- future aesthetic unlock choices;
- rating stars;
- best score and best Style Stars;
- inventory item ownership;
- item fragments;
- room placements;
- active loadout;
- set progress cache or derived state;
- tutorial flags;
- debug seed where useful.

Use derived state for set progress when possible. Cache only if performance requires it.

## Room Editor

Room editor modules:

| Module | Responsibility |
| --- | --- |
| Room layout | Defines zones, subslots, accepted categories, accepted sizes, and conflict rules. |
| Placement service | Validates item placement, removal, swaps, and blocked subslots. |
| Loadout service | Equips owned eligible items into 2 active slots. |
| Set service | Derives Bubblegum Lounge threshold progress. |
| Style score service | Calculates score from item and set data only. |
| Room UI | Renders shell, zones, item drawer, active tray, and set panel. |

Placement should use tap-to-zone or drag-to-zone. It must not require pixel-perfect positioning.

## Effect Pipeline

Room powers should not mutate level data directly. Use a pipeline:

1. pre-start screen reads active loadout;
2. effect resolver converts active items and set bonuses into normalized effects;
3. level setup applies `startLevel` effects;
4. board engine emits events during play;
5. effect resolver responds to allowed triggers;
6. reward resolver applies end-of-level modifiers.

First-playable triggers:

- `startLevel`;
- `afterCascade`;
- `beforeCaptureHit`;
- `afterSpecialActivated`;
- `afterWinReward`.

## Module Boundaries

| Module | Owns | Does not own |
| --- | --- | --- |
| `content` | Data definitions and validation. | Runtime board state. |
| `board` | Grid, moves, matches, specials, blockers, objective events. | Inventory and room placement. |
| `objectives` | Objective counters and win checks. | Reward persistence. |
| `rewards` | Reward bundle resolution. | Board rendering. |
| `inventory` | Ownership, fragments, duplicates. | Room zone layout. |
| `room` | Placement, active loadout, style score, set progress. | Match detection. |
| `effects` | Normalized perk application. | Screen navigation. |
| `save` | Local persistence and migrations. | Gameplay rules. |
| `ui` | SwiftUI screens, components, responsive layout. | Core rules. |
| `boardScene` | SpriteKit rendering, touch input, tile motion, VFX. | Match rules, rewards, inventory, save writes. |

## Testing Strategy

Minimum test coverage before first playable acceptance:

- content registry rejects missing ids;
- chapter and aesthetic unlock choice references validate;
- board dimensions initialize from first-playable 7x7 level data;
- match detection covers horizontal, vertical, 4-match, 5-match, L/T shapes;
- cascades and refill terminate;
- illegal swaps do not consume moves;
- specials clear expected cells;
- Display Glass hit states decrement correctly;
- Checkout Zone captures drop objects correctly;
- objectives update from matches, specials, blocker clears, and captures;
- rewards persist after win;
- full captures are not kept after loss;
- room placement rejects incompatible category and size;
- active perks produce expected normalized effects;
- save migration version `1` loads and resets.

Manual QA is defined in `QA-ACCEPTANCE-CHECKLIST.md`.

## Implementation Risks

| Risk | Mitigation |
| --- | --- |
| Board logic becomes coupled to Y2K visuals | Keep tile ids and presentation assets separate from engine rules. |
| Room perks become one-off level scripts | Route all active powers through normalized effect triggers. |
| Content ids drift | Validate registry on boot and in tests. |
| Mobile board readability fails | Test early with placeholder assets at target dimensions. |
| Room editor becomes too complex | Use authored zones and simple conflict rules only. |
| Save data becomes hard to migrate | Version save data from the first build. |
| Scope expands into live-ops or monetization | Keep those systems out of first playable. |
