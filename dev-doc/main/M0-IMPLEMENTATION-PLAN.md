# M0 Implementation Plan

## Purpose

This document is the execution plan for starting M0. It assumes the locks in
`MVP-SCOPE.md`, `IOS-M0-BUILD-LOCK.md`, `TECHNICAL-ARCHITECTURE.md`, and
`DATA-SCHEMAS.md` are already approved.

M0 creates the native iOS project spine only. It should make the app boot,
route, load and validate content, persist save v1, expose debug reset/inspect,
and host a placeholder 7x7 board surface. It should not implement match-3
gameplay, rewards, room editing, production art, or playable extra worlds.

## M0 Success Definition

M0 is complete when all of the following are true:

- native iOS app boots to the Y2K Mall Floor 1 chapter map;
- SwiftUI route placeholders exist for chapter map, pre-start, board, reward,
  item reveal, room editor, and collection;
- SpriteKit board host displays a stable 7x7 placeholder grid from level data;
- bundled JSON content loads through Swift `Codable` models;
- content validation rejects missing ids, bad references, wrong counts, invalid
  chapter links, invalid unlock choices, and unsupported board dimensions;
- local save v1 creates, loads, resets, and exposes debug inspect output;
- chapter completion, unlocked chapter/world, and pending aesthetic unlock-choice
  state exist in save data;
- deterministic seed value is available for future board tests and debug play;
- XCTest covers content loading/validation, save v1, chapter/unlock state, board
  dimensions, room placement constraints, active loadout constraints, and six
  perk definitions.

## Execution Order

### 1. Create Native iOS Project Spine

Create the app and test targets with the approved module layout:

```text
AestheticaApp/
  App/
  UI/
  BoardScene/
  Content/
  BoardEngine/
  Objectives/
  Rewards/
  Effects/
  Inventory/
  Room/
  Save/
  Debug/
AestheticaTests/
  ContentTests/
  BoardEngineTests/
  ObjectiveTests/
  RewardTests/
  EffectTests/
  RoomTests/
  SaveTests/
```

Acceptance:

- app target builds;
- XCTest target builds;
- modules/folders exist with placeholder files only where needed to compile;
- no gameplay logic is implemented yet.

### 2. Add SwiftUI App Shell And Routes

Create route placeholders for:

- Chapter Map;
- Level Pre-Start;
- Board;
- Reward;
- Item Reveal;
- Room Editor;
- Collection;
- Debug.

Acceptance:

- app boots to Chapter Map;
- each route can be opened with placeholder state;
- routes do not hardcode gameplay results;
- route names match `UI-FLOW-FIRST-PLAYABLE.md`.

### 3. Add SpriteKit Board Host

Create a SpriteKit scene hosted by SwiftUI for the Board route.

Acceptance:

- scene renders a stable 7x7 placeholder grid from `BoardDefinition`;
- grid dimensions are read from level data, not hardcoded in the scene;
- touch coordinates can be logged or highlighted for debug;
- no swap, match, cascade, special, blocker, or capture logic is implemented.

### 4. Define Codable Content Models

Create Swift `Codable` models for:

- worlds;
- chapters;
- aesthetic unlock choices;
- tiles;
- specials;
- board elements;
- levels;
- objectives;
- decor items;
- perks;
- sets;
- room zones;
- reward tables.

Acceptance:

- models follow `DATA-SCHEMAS.md`;
- `LevelDefinition` includes `chapterId`;
- `BoardDefinition` supports data-defined `width` and `height`;
- content model names are world-agnostic where possible.

### 5. Create Bundled First Content Files

Add bundled JSON files:

- `worlds.json`
- `chapters.json`
- `aesthetic-unlock-choices.json`
- `tiles.json`
- `specials.json`
- `board-elements.json`
- `levels-y2k-first-12.json`
- `decor-items-y2k-first-playable.json`
- `perks-y2k-first-playable.json`
- `sets-y2k-first-playable.json`
- `room-zones-y2k-lounge.json`
- `reward-tables-y2k-first-12.json`

Acceptance:

- ids match `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md`;
- levels match `LEVEL-DESIGN-FIRST-12.md`;
- Y2K Mall Floor 1 contains exactly 12 levels;
- future unlock-choice data can represent a one-of-three new aesthetic choice,
  but no extra world content is playable.

### 6. Implement Content Registry And Validation

Create a content registry that loads all bundled content and validates it before
the app uses it.

Validation must check:

- required first-playable counts;
- every referenced id exists;
- every level belongs to a valid chapter;
- `y2k_mall_floor_1` has 12 level ids;
- board dimensions for first-playable levels are 7x7;
- rewards reference valid item/currency/unlock ids;
- perks reference valid items/effects/triggers;
- sets reference valid item ids;
- room zones reference valid categories/sizes;
- unlock choices offer valid locked world ids and `pickCount == 1`.

Acceptance:

- invalid content fails loudly in debug;
- XCTest includes passing and failing validation fixtures;
- app shell blocks play routes if content validation fails.

### 7. Implement Save V1

Create local file-backed JSON save for:

- schema version;
- settings;
- unlocked level/chapter/world state;
- completed chapter ids;
- pending unlock-choice ids;
- completed level records;
- wallet;
- inventory and fragments;
- room placements;
- active loadout;
- tutorial flags;
- debug seed.

Acceptance:

- clean install creates default save;
- save encodes and decodes;
- reset returns to default state;
- debug inspect can show current save state;
- migration entry point exists even if only version `1` is supported.

### 8. Add Debug Surface

Create developer-only controls for:

- reset save;
- inspect save;
- set deterministic seed;
- jump between route placeholders;
- show content validation result.

Acceptance:

- debug controls are unavailable or clearly isolated from normal player flow;
- reset and inspect work without editing files manually;
- deterministic seed is persisted or injected consistently for future tests.

### 9. Add Minimum XCTest Suite

Required M0 tests:

- content registry loads all bundled files;
- first-playable counts match scope;
- missing id fixtures fail validation;
- invalid chapter/unlock-choice fixtures fail validation;
- all first-playable boards initialize as 7x7;
- save v1 default, encode, decode, reset, and migration entry point work;
- active loadout rejects unowned or inactive items;
- room placement rejects incompatible category/size examples;
- six perk definitions load with deterministic triggers/effects;
- deterministic seed can be set and read.

Acceptance:

- tests pass locally;
- test names identify the contract they protect;
- M1 can add board-rule tests without restructuring M0 tests.

## M0 File Ownership

M0 may create or modify:

- native iOS project files;
- Swift source files under approved module folders;
- bundled JSON content files;
- XCTest files;
- documentation only when implementation discovers a real mismatch.

M0 must not create:

- production art pipeline;
- backend, account, cloud save, monetization, social, or live-ops code;
- playable Plant Greenhouse, Dreamy Bedroom, Kawaii Kitchen, or Y2K Mall Floor 2
  content;
- full match-3 rules, reward resolution, room editor behavior, or collection
  progression beyond placeholders and validation.

## Handoff To M1

M1 can start when M0 provides:

- compiling app and test targets;
- validated first-playable content registry;
- 7x7 SpriteKit board host connected to level data;
- save v1 and debug reset/inspect;
- deterministic seed support;
- tests proving content, save, chapter, unlock-choice, and dimension contracts.

The first M1 task is pure Swift board initialization and legal swap/match
foundation, with SpriteKit remaining a renderer/input surface rather than the
owner of board rules.
