# iOS M0 Build Lock

## Purpose

This document locks the minimum implementation contract for starting M0. It is
not a build spec for the full game; it exists so a Swift developer can create
the first playable spine without reopening stack, content, save, or test scope.

## Approved Stack

- Native iOS first playable.
- SwiftUI for app shell, navigation, menus, reward, room, and collection screens.
- SpriteKit for the match-3 board surface, touch interaction, tile motion, and
  board VFX.
- Pure Swift modules for board rules, objectives, rewards, effects, inventory,
  room placement, content validation, and save logic.
- Bundled Codable JSON for prototype content.
- Local JSON file save for progression, inventory, room state, active loadout,
  tutorial flags, and debug seed. UserDefaults is acceptable only for simple
  settings.
- XCTest for deterministic rules, content, reward, room, effect, and save tests.

React is not the default for M0 because the first risk is native touch feel,
board readability, animation timing, local persistence, and deterministic rule
testing on iPhone. Cross-platform technology can be reconsidered after the first
playable proves the loop.

## M0 Deliverables

- Bootable iOS app with a Y2K Mall entry route.
- SwiftUI navigation placeholders for chapter map, pre-start, board, reward, item
  reveal, room editor, and collection.
- SpriteKit board host placeholder with a 7x7 first-playable layout contract and
  data-defined board dimensions for later chapters.
- Bundled content registry loading worlds, tiles, specials, board elements,
  chapters, aesthetic unlock choices, levels, decor items, perks, sets, room
  zones, and rewards.
- Save version `1` with reset and debug inspect support.
- Deterministic seed controls for board tests and debug play.
- Placeholder Y2K visual kit references by content id.

## Recommended Project Layout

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

Keep rendering code out of `BoardEngine`, and keep save writes out of gameplay
rule modules.

## First Content Files

Start with bundled JSON files under the app target:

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

Content ids must match `CONTENT-LIST-Y2K-FIRST-PLAYABLE.md` and references must
fail validation loudly in debug builds and XCTest.

## Minimum XCTest Targets

- Content registry id and count validation.
- 7x7 board initialization and deterministic seed use.
- Chapter completion and future aesthetic unlock-choice validation.
- Save version `1` encode, decode, reset, and migration entry point.
- Room zone placement validation for category, size, and subslots.
- Active loadout validation for two owned eligible items.
- Six deterministic first-playable perk rules.

## Out Of Scope Before M0

- Implementing match resolution, cascades, specials, blockers, capture, room
  editor behavior, or reward UI beyond placeholders.
- Production art, audio, monetization, accounts, backend, cloud save, social,
  live events, additional worlds, or full MVP content expansion.
