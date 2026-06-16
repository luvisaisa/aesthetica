# AESTHETICA MVP Scope

## Purpose

This document defines the exact first playable scope for AESTHETICA. It turns
the broader product, game, room, decor, and Y2K Mall design direction into a
bounded implementation target with clear in/out rules, milestone order, and
acceptance criteria.

The MVP is not the full launch game. It is the smallest production-minded build
that proves the signature loop:

1. play a Y2K Mall match-3 level;
2. capture decor from the board;
3. place that decor in the Y2K lounge;
4. activate a room power;
5. feel that room power affect a later board;
6. replay for collection progress.

## MVP Goal

Build one polished, data-driven vertical slice of World 1: **Y2K Mall**.

The build should prove that AESTHETICA is more than a themed match-3 game. A
player must understand, through play, that room decoration is progression and
that captured decor is the bridge between board play and long-term collection.

## First Playable Scope

The first playable is narrower than the full MVP target in the system docs. It
exists to prove the game loop before content production scales.

### Exact First Playable Content

| Surface | First playable scope |
| --- | --- |
| World/chapter | Y2K Mall Floor 1 only |
| Levels | 12 authored levels |
| Board size | 7x7 for first playable; later chapters may test 8x8 through data-defined board dimensions |
| Core tiles | 6 readable Y2K Mall tiles |
| Specials | 3 specials: Glitter Star, Mirror Ball Pop, CD Burst |
| Blockers/elements | 2 blockers/elements: Display Glass and Checkout Zone |
| Objective families | 3 families: collect tiles, clear blockers, capture/drop decor |
| Decor items | 12 implemented Y2K decor items |
| Functional perks | 6 working decor perks |
| Room | 1 Y2K lounge shell |
| Room placement | 6 authored zones with simple subslots |
| Active room slots | 2 normal active slots |
| Sets | 1 named set with 2/4/6 thresholds |
| Diva | Plasma TV visible as locked progress, with prototype effect available in a debug or milestone build |
| Economy | Style Stars, Y2K World Tokens, Fragments |
| Progression | Local save, level unlocks, chapter completion state, future aesthetic unlock choice state, item ownership, room placement, active loadout |
| Screens | Chapter map, level pre-start, board, reward, item reveal, room editor, collection |
| Event/live ops | Out of first playable |
| Monetization | Out of first playable |
| Social | Out of first playable except an optional static room-card preview |

### First Playable Critical Path

1. Player starts in Y2K Mall Floor 1 and enters Level 1.
2. Level 1 teaches basic swaps, matches, moves, and Style Stars.
3. Level 2 teaches Glitter Star creation and activation.
4. Level 3 introduces Display Glass.
5. Level 4 teaches two simultaneous objectives without decor capture.
6. Level 5 introduces the first decor capture object and unlocks the room.
7. Reward flow reveals the captured decor or fragment progress.
8. Player places the first decor item in the Y2K lounge.
9. Player equips the first active room power.
10. Level 6 shows that room power affecting the board.
11. Levels 7 to 12 introduce the second active slot, Checkout Zone, first set
    threshold, and replay rewards.
12. Completing Level 12 marks Y2K Mall Floor 1 complete and prepares the next
    chapter choice model. The first playable does not implement other worlds,
    but data should support unlocking Y2K Mall Floor 2 and choosing one new
    aesthetic Chapter 1 from three offered locked worlds.

### Future Chapter Progression Model

AESTHETICA progression uses 12-level aesthetic chapters. Completing a chapter
unlocks the next chapter in that same aesthetic and, at selected milestones,
lets the player choose one new aesthetic Chapter 1 from three offered locked
worlds.

Difficulty scales by chapter number and by world unlock order. Earlier unlocked
aesthetics are gentler entry points; later unlocks remain introductory for their
own aesthetic but start slightly more demanding. This keeps progression
semi-linear without forcing players to stay in one aesthetic for a long run.

## Full MVP Scope

After the first playable is proven, the MVP expands through the chapter map, not
one long mandatory Y2K-only track. Y2K Mall remains the first production content
base, but post-Floor-1 planning should include both Y2K Mall Floor 2 and the
first player-selected new aesthetic Chapter 1 path.

### Full MVP Content Target

| Surface | Full MVP scope |
| --- | --- |
| World/chapter coverage | Y2K Mall Floor 1 and Floor 2, plus the first new aesthetic Chapter 1 choice path when content production is approved |
| Levels | 12-level chapters; Y2K Mall may scale toward 30 authored levels, but not as a forced single-aesthetic run |
| Core tiles | 6 core tiles, optional 7th only if readability is proven |
| Specials | 3 core specials plus combination behavior |
| Blockers/elements | 4 blockers/elements: Display Glass, Gift Wrap, Security Tag, Checkout Zone |
| Objective families | 4 families: collect, clear blockers, capture fragments, drop objects |
| Decor items | 30+ decor items across the approved chapter-map expansion, led by Y2K Mall |
| Functional perks | At least 10 working perks across capture, combo, special creation, starting board, event economy placeholder, and set synergy |
| Room | 1 Y2K lounge shell with authored hybrid zones and subslots |
| Active room slots | 3 normal active slots by late World 1 |
| Sets | 2 named sets with 2/4/6 thresholds |
| Diva | Plasma TV fragment path and prototype active effect |
| Economy | Style Stars, Y2K World Tokens, Fragments, limited Event Currency placeholder |
| Progression | Local persistence for level status, chapter/world unlock state, stars, inventory, fragments, room placement, active loadout, and set progress |
| Replay | Replay completed levels for fragments, Style Stars, rating improvements, and rare progress |
| Event | One lightweight event prototype using existing board, reward, and collection systems |
| Social | One local room-card showcase preview |
| Monetization | No real purchase flow; optional reward/ad/shop hooks can be stubbed only as non-functional placeholders |

## In Scope

- Swap-based match-3 board with move-limited levels.
- Legal move detection, cascades, refills, failure, win state, and level restart.
- Level data loaded from reusable definitions.
- Y2K Mall tile definitions and world presentation data.
- Three readable special tile behaviors.
- Display Glass and Checkout Zone as the first board elements.
- Objective tracking for tile collection, blocker clears, and decor capture/drop.
- Reward screen showing Style Stars, rating stars, fragments, decor, and first-clear rewards.
- Item ownership, fragments, duplicate conversion, and basic rarity display.
- Y2K lounge room editor using authored zones instead of full freeform placement.
- Active room loadout with two slots in first playable and three slots by full
  MVP.
- Room powers applied through a clear pre-level effect pipeline.
- One named set in first playable, two named sets by full MVP.
- Style score from item and set data only.
- Collection screen filtered to Y2K Mall.
- Local save persistence.
- Basic analytics-style event logging to support later tuning, even if written
  only to local debug output.
- Mobile-first readability and input assumptions.

## Out Of Scope

- Playable additional worlds beyond Y2K Mall Floor 1.
- Global home or cross-world mixed room as the primary progression surface.
- Fully freeform room editor.
- Advanced physics-based room placement.
- Real-money purchases, live shop, paid bundles, or platform payment
  integration.
- Forced ads or rewarded ad implementation.
- Energy/hearts tuning.
- Account system, cloud save, friends, guilds, or real backend services.
- Real leaderboard competition.
- Procedural level generation.
- Large live-ops calendar.
- Multiple event formats.
- Random perk reroll economy.
- Full Diva upgrade tree.
- Off-aesthetic affinity and cross-world item penalties.
- Accessibility-localization pass beyond core readability requirements.
- Production audio library.
- Final content balance.

## Milestone Order

### M0 - Project Spine

Goal: create a runnable project that can host the game loop without locking the
implementation to hardcoded Y2K-only assumptions.

Deliverables:

- native iOS app shell and navigation skeleton;
- Swift content data structure for worlds, chapters, unlock choices, tiles,
  levels, items, room zones, perks, sets, and rewards;
- local save model;
- debug reset and seed controls;
- placeholder Y2K Mall visual kit.

Acceptance:

- the app boots to a Y2K Mall entry point;
- content can be changed through data without editing core board code;
- chapter and future aesthetic unlock state can be represented without adding
  playable non-Y2K content;
- local save can be reset and inspected during development.

### M1 - Match-3 Board

Goal: prove the base board is playable and readable.

Deliverables:

- swap input;
- match detection;
- cascades and refill;
- move counter;
- win and fail states;
- 6 Y2K core tiles;
- Level 1 to Level 3.

Acceptance:

- a player can complete three levels without debug controls;
- illegal swaps are rejected clearly;
- cascades resolve deterministically without soft-locking;
- tile shapes remain readable at phone size.

### M2 - Specials And Objectives

Goal: add the first satisfaction layer and objective system.

Deliverables:

- Glitter Star line clear;
- Mirror Ball Pop area clear;
- CD Burst color clear;
- collect-tile objective;
- Display Glass clear objective;
- objective tray;
- Level 4 to Level 6.

Acceptance:

- each special can be created, activated, and scored;
- objectives update immediately and accurately;
- level success depends on objectives, not only score;
- player can tell what remains before the level ends.

### M3 - Decor Capture And Rewards

Goal: prove that board play can produce decor collection progress.

Deliverables:

- capture/drop decor board object;
- Checkout Zone;
- fragment and full-item rewards;
- item reveal card;
- reward screen;
- 12 first-playable decor items;
- Level 7 to Level 9.

Acceptance:

- at least one decor object can be captured from a level;
- reward flow clearly connects captured board object to inventory progress;
- fragments persist after winning;
- failed levels do not grant full captures unless explicitly marked as partial
  progress.

### M4 - Room Loop

Goal: prove that captured decor becomes room progression.

Deliverables:

- Y2K lounge shell;
- 6 authored zones;
- item placement and removal;
- active loadout with 2 slots;
- 6 working item perks;
- pre-level room power summary;
- Level 10 to Level 12.

Acceptance:

- player can place newly earned decor without leaving the critical path;
- active perks visibly affect later levels;
- room editor prevents invalid placement without requiring pixel-perfect drag;
- pre-level UI shows which powers are active.

### M5 - Set And Replay

Goal: prove early collection motivation beyond one-time level completion.

Deliverables:

- first named set, preferably Bubblegum Lounge;
- 2/4/6 threshold logic;
- style score;
- replay rewards for completed levels;
- collection screen;
- rating star improvement.

Acceptance:

- placing set items changes set progress and style score;
- replaying a completed level can produce useful fragment or star progress;
- collection screen shows owned, locked, and fragment-progress items;
- player can understand why replaying matters.

### M6 - Full MVP Expansion

Goal: scale the proven first playable to a complete World 1 MVP.

Deliverables:

- post-Floor-1 chapter map expansion;
- Y2K Mall Floor 2 content;
- first new aesthetic Chapter 1 choice path when content production is approved;
- Gift Wrap and Security Tag;
- 30 implemented decor items;
- 2 named sets;
- 3 normal active slots;
- Plasma TV fragment milestones;
- Plasma TV active effect prototype: start level with one fixed Glitter Star;
- one lightweight event prototype;
- local room-card showcase preview.

Acceptance:

- a new player can progress through 30 levels with no debug intervention;
- core loop remains understandable after systems expand;
- Plasma TV progress is visible but not required to finish normal levels;
- event prototype reuses existing systems instead of one-off logic;
- the build can be tuned by editing level, item, reward, and room data.

## Acceptance Criteria

### First Playable Acceptance

The first playable is accepted when all of the following are true:

- 12 Y2K Mall Floor 1 levels are playable in order with local progression.
- A new player can capture at least one decor item or fragment from the board.
- The player can place captured decor in the Y2K lounge.
- The player can equip at least one active decor power.
- A later level visibly changes because of the equipped room power.
- One named set can reach at least its 2-piece threshold.
- Rewards, inventory, placement, active loadout, and level progress persist
  locally after app restart.
- No critical path requires payment, ads, backend services, or debug controls.
- Board state, objective progress, and move count remain readable at mobile
  dimensions.
- The implementation has no known board soft-lock in normal play.

### Full MVP Acceptance

The full MVP is accepted when all of the following are true:

- chapter map progression is playable through at least one same-aesthetic
  continuation and one new-aesthetic Chapter 1 path.
- The board supports 6 core tiles, 3 specials, 4 board elements, and 4 objective
  families.
- At least 30 decor items exist across approved chapter-map content with
  category, size, rarity, source, perk, set, and footprint data.
- The Y2K lounge supports hybrid placement, active loadout, style score, and set
  progress.
- Two named sets support 2/4/6 thresholds.
- Three normal active slots are available by late World 1.
- Plasma TV has visible fragment progress and the prototype fixed-Glitter-Star
  effect.
- Replay produces meaningful collection or rating progress.
- One event prototype runs on existing level, reward, item, and collection
  systems.
- Local persistence covers progression, inventory, fragments, room placement,
  loadout, stars, and event progress.
- The game remains playable without paid boosters, paid-only powers, forced ads,
  or backend services.

## Non-Negotiable Quality Gates

- Board readability beats decorative treatment.
- Room powers must be legible before they are deep.
- Data shapes must anticipate future aesthetic chapters even though only Y2K
  Mall Floor 1 ships in the first playable.
- Decor perks should affect decisions, not guarantee wins.
- Plasma TV can be prestigious, but normal progression cannot require it.
- Style score must use item and set data only; no separate Style Points system.
- First playable scope should not expand until the board, capture, room, and
  replay loop are proven end to end.

## Open Decisions Before Production Lock

These decisions can stay flexible during prototyping but must be locked before
full MVP content production:

1. Final six Y2K core tiles.
2. Exact six Y2K lounge zones in first playable.
3. Exact Bubblegum Lounge item list and threshold values.
4. Plasma TV fragment count and milestone levels.
5. Which event prototype ships first after the 30-level MVP is stable.
6. Whether the MVP includes a static social room card or defers all social
   showcase work.
7. Minimum device and viewport targets for mobile readability testing.

Board size is locked to 7x7 for the first playable. The engine and content
schema should keep board dimensions data-defined so later chapters can test 8x8
after readability is proven.

## Related Documents

- `AESTHETICA-CONCEPT-PLAN.md`
- `GAME-DESIGN.md`
- `WORLD-Y2K-MALL.md`
- `DECOR-SYSTEM.md`
- `ROOM-SYSTEM.md`
