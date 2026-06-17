# Y2K Mall First 12 Levels

## Purpose

This document defines the exact first 12 levels for Y2K Mall Floor 1. Counts follow `MVP-SCOPE.md`: one 7x7 board size, 6 tiles, 3 specials, 2 board elements, and 3 objective families.

## Shared Board Assumptions

- Board size: 7x7.
- Tiles: Flip Phone, Purple Heart Gem, Blue Star, Shopping Bag, Mirror Ball, CD.
- Specials: Glitter Star, Mirror Ball Pop, CD Burst.
- Board elements: Display Glass and Checkout Zone.
- Objective families: collect tiles, clear blockers, capture/drop decor.
- Rating stars: score thresholds tuned after implementation; initial thresholds should rise by level band.
- Full decor captures require a win.

## Level Table

| Level | Moves | Objectives | Board setup | Tutorial beat | Reward/unlock |
| ---: | ---: | --- | --- | --- | --- |
| 1 | 18 | Collect 18 Flip Phones | Open 7x7, 5 tile types, no blockers | Swap, match, moves, Style Stars | Unlock Level 2; 80 Style Stars |
| 2 | 20 | Collect 16 Blue Stars | Open board, scripted early 4-match opportunity | Create and use Glitter Star | Unlock Level 3; 90 Style Stars |
| 3 | 22 | Clear 8 Display Glass | 8 single-hit glass cells around center | Adjacent matches clear glass | Unlock Level 4; 2 Bubble Lamp fragments |
| 4 | 22 | Collect 20 Purple Hearts; clear 10 Display Glass | Light glass cluster with 6 tile pool | Objective tray with two counters | Unlock Level 5; Bubble Lamp item reveal if fragment threshold met |
| 5 | 24 | Capture 1 Bubble Lamp drop object | One drop object above bottom Checkout Zone lane | Decor capture connects board to room | Unlock room editor; place Bubble Lamp; active slot 1 |
| 6 | 24 | Collect 18 Blue Stars; clear 12 Display Glass | Glass near lower half, more cascade space | Active Bubble Lamp perk preview | Unlock Glass Coffee Table fragments |
| 7 | 25 | Capture 1 Shopping Bag decor object | Drop object starts upper middle; Checkout Zone bottom row | Drop object movement and checkout capture | Unlock active slot 2; Designer Shopping Bags (`designer_bags`) fragments |
| 8 | 25 | Collect 22 CDs; capture 1 CD Stack fragment object | First CD Burst tutorial setup | Create and use CD Burst | Unlock CD Stack fragments |
| 9 | 26 | Clear 14 Display Glass; capture 1 Glass Coffee Table fragment object | Mixed glass and drop lane | Captures can coexist with blocker objectives | Unlock Glass Coffee Table if threshold met |
| 10 | 26 | Collect 24 Shopping Bags; capture 1 Heart Pillow drop object | More tile-color pressure, clean capture lane | Equip second room power | Unlock set panel; Bubblegum Lounge progress |
| 11 | 27 | Clear 16 Display Glass; collect 20 Mirror Balls | Denser glass with Mirror Ball Pop setup | Area special clears blockers | Unlock Purple Sofa fragments |
| 12 | 28 | Capture 2 decor drop objects; collect 28 Blue Stars | Two drop lanes to Checkout Zone | Replay and collection motivation | Unlock collection screen; Plasma TV locked progress panel |

## Level Details

### Level 1 - Atrium Hello

- Goal: teach the board without room systems.
- Tile pool: Flip Phone, Purple Heart Gem, Blue Star, Shopping Bag, CD.
- No specials tutorial copy beyond normal match feedback.
- Acceptance: player understands move limit and collect objective.

### Level 2 - Star Spark

- Goal: teach Glitter Star.
- Tile pool: Flip Phone, Purple Heart Gem, Blue Star, Shopping Bag, CD.
- Use seeded board to offer one obvious 4-match in first two moves.
- Acceptance: player creates or activates one Glitter Star before win.

### Level 3 - Glass Case

- Goal: introduce Display Glass.
- Tile pool: all 6 tiles.
- 8 single-hit glass cells.
- Acceptance: glass clears through adjacent matches or specials.

### Level 4 - Boutique Counter

- Goal: teach two simultaneous objectives.
- Reward 2 Bubble Lamp fragments on first clear.
- Acceptance: objective tray remains readable with two counters.

### Level 5 - First Find

- Goal: first decor capture and room transition.
- One Bubble Lamp drop object starts in upper-middle column.
- Checkout Zone occupies two bottom cells.
- First clear awards Bubble Lamp directly if fragments have not unlocked it.
- Acceptance: reward flow leads to item reveal and room placement.

### Level 6 - Powered Return

- Goal: show active Bubble Lamp perk in a later level.
- Bubble Lamp perk increases Glitter Star creation support through a clear pre-start message and deterministic first-use effect if needed.
- Acceptance: player can see room power influence without reading external docs.

### Level 7 - Checkout Lane

- Goal: teach Checkout Zone as recurring capture element.
- First clear awards Designer Shopping Bags (`designer_bags`) fragments.
- Unlock active slot 2 after clear.
- Acceptance: player understands drop path to bottom capture zone.

### Level 8 - CD Burst

- Goal: teach CD Burst.
- Seed board to support a 5-match opportunity by early play.
- First clear awards CD Stack fragments.
- Acceptance: CD Burst clears one selected tile type.

### Level 9 - Display Table

- Goal: combine blocker clears and capture.
- First clear awards Glass Coffee Table fragments.
- Acceptance: capture progress and blocker objective both update from specials.

### Level 10 - Lounge Set

- Goal: introduce second active power and first set progress.
- First clear awards Heart Pillow.
- Unlock set panel after room transition.
- Acceptance: placing Bubble Lamp plus Heart Pillow shows Bubblegum Lounge 2-piece progress if both are placed.

### Level 11 - Mirror Pop

- Goal: reinforce Mirror Ball Pop and denser blocker clearing.
- First clear awards Purple Sofa fragments.
- Acceptance: area clear is useful but not required to win.

### Level 12 - Replay Hook

- Goal: finish first-playable arc with collection and replay motivation.
- First clear awards Glitter Rug fragments and Plasma TV locked progress reveal.
- Unlock collection screen and replay explanation.
- Mark Y2K Mall Floor 1 complete and prepare the future chapter unlock choice.
- Acceptance: replay rewards are visible for earlier levels.

## Internal Consistency Checks

- Levels 1-12 use only Y2K Mall.
- The level set uses exactly 6 core tiles, 3 specials, 2 board elements, and 3 objective families.
- Room systems unlock only after decor capture is introduced.
- Set progress is introduced after at least two Bubblegum Lounge items can be owned.
- Plasma TV is visible as locked progress, not required for normal completion.
