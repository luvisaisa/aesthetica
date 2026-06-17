# AESTHETICA World Guideline Template

## Purpose

Use this template before building a new aesthetic world. A world is not only a
skin. It must define a visual identity, match-3 tile language, blockers,
objectives, decor catalog, room/showcase, set structure, Diva chase, economy
hooks, events, and progression rules.

Complete this guideline before implementation so the world can produce coherent
levels, decor, room builds, events, and monetization without contradicting the
core systems.

Required references:

- `GAME-DESIGN.md`
- `DECOR-SYSTEM.md`
- `ROOM-SYSTEM.md`

Optional reference:

- an existing completed world bible, such as `WORLD-Y2K-MALL.md`

## World Summary

| Field | Answer |
| --- | --- |
| World name | TBD |
| Unlock order | TBD |
| Core aesthetic | TBD |
| Primary room/showcase | TBD |
| First player emotion | TBD |
| Primary build themes | TBD |
| Signature board modifier | TBD |
| Diva item | TBD |
| Main event fantasy | TBD |

## First Eight World Lineup

Use this order for the first content arc unless the product direction changes.

| # | World | Refined concept | Visual identity |
| ---: | --- | --- | --- |
| 1 | Y2K Mall | Flagship world with glossy mall culture, flip phones, lip gloss, food court, arcade, and fashion boutiques | Pink chrome, lavender glass, pearlescent whites, cyan glow |
| 2 | Kawaii Cafe | Cute, sweet, plushy, collectible cafe fantasy | Pastel desserts, bear chairs, bunny mugs, strawberry milk, rounded UI |
| 3 | Botanical Loft | Plants, sunlight, cozy apartment, wellness-core | Greenery, terracotta, cream, rattan, hanging plants, soft gold |
| 4 | Midnight Edge | Edgy dark glam, alt fashion, moody bedroom / underground lounge | Black, burgundy, chrome, vinyl, chains, neon red/purple |
| 5 | Soft Minimal | Calm, elegant, clean girl / gallery apartment energy | Warm whites, beige, stone, glass, subtle blush, sparse luxury |
| 6 | Cyber Studio | Cute-premium computer and tech world | Transparent monitors, keyboards, holograms, pixel charms, cyan/purple LEDs |
| 7 | Cat Condo | Cozy luxury pet apartment / cat cafe / collectible cat fantasy | Cat trees, velvet cushions, fish bowls, paw icons, sunbeams |
| 8 | Maximalist Dreamhouse | Curated clutter, eclectic collector-core, colorful home fantasy | Pattern mixing, gallery walls, funky furniture, saturated jewel tones |

### One-line Pitch

Write one sentence that explains what this world feels like and why the player
wants to collect it.

Example structure:

`[World name] is a [aesthetic fantasy] world about collecting [decor identity]
through [board identity], then building [room identity] around [build themes].`

## Design Goals

Every world should define 5 to 8 concrete goals.

Required goal categories:

- what the world teaches or expands mechanically;
- what the world adds visually;
- what build strategy it supports;
- what decor fantasy it unlocks;
- what replay/event hook it introduces;
- how it differentiates from earlier worlds.

## Visual Identity

### Palette

Define primary colors, accent colors, and colors to avoid overusing.

| Role | Colors |
| --- | --- |
| Primary | TBD |
| Accent | TBD |
| Rare/drop highlight | TBD |
| UI glass/panel treatment | TBD |
| Warning/blocked state | TBD |

### Materials

List the materials that make the world recognizable:

- TBD;
- TBD;
- TBD.

### Shape Language

Define the silhouettes and visual motifs:

- tile shapes;
- room furniture shapes;
- blocker shapes;
- UI motifs;
- VFX motifs.

### Readability Rules

Every world must protect board readability:

- each tile must be identifiable by silhouette;
- objective icons must match board icons;
- blockers must show hit state clearly;
- rare objects must be visible without hiding normal play;
- decorative VFX must never obscure match decisions.

## Audio Direction

Define the audio identity:

- match sounds;
- special tile sounds;
- decor capture sounds;
- Diva sounds;
- room ambience;
- event ambience.

## Tile Set

Start with 6 core tiles. Add a 7th only if readability is proven.

| Tile | Silhouette/readability role | Gameplay association |
| --- | --- | --- |
| TBD | TBD | TBD |
| TBD | TBD | TBD |
| TBD | TBD | TBD |
| TBD | TBD | TBD |
| TBD | TBD | TBD |
| TBD | TBD | TBD |
| Optional 7th | TBD | TBD |

### Tile Rules

- Each tile needs a distinct silhouette.
- Tiles should represent the world fantasy, not generic shapes.
- At least one tile should connect to decor capture.
- At least one tile should connect to special creation or scoring.
- At least one tile should connect to a major set or Diva theme.

## Special Tiles

Worlds can reskin the core special types, but the effects should stay readable.

| Generic special | World skin | Creation | Effect |
| --- | --- | --- | --- |
| Line clear | TBD | 4 in a row | Clears row or column |
| Area burst | TBD | L or T match | Clears nearby area |
| Color clear | TBD | 5 in a row | Clears all tiles of one type |
| Capture helper | TBD | 2x2 or world rule | Targets decor/objective |
| Event collector | TBD | Event or item perk | Collects event/capture objects |

### Special Combination Notes

Define whether any combinations get world-specific visuals or targeting rules.

## Blockers And Board Elements

Each world should launch with 3 to 4 blockers/elements and reserve harder
mechanics for later chapters or events.

| Blocker/element | Behavior | Visual | Difficulty role |
| --- | --- | --- | --- |
| TBD | TBD | TBD | Intro/core |
| TBD | TBD | TBD | Core |
| TBD | TBD | TBD | Mid-world |
| TBD | TBD | TBD | Late/event |

### Blocker Rules

- Each blocker must have clear hit states.
- Blockers should express the world fantasy.
- Blockers should support decor capture, not only slow the board.
- Avoid introducing too many blocker behaviors before the room loop is taught.

## Objectives

Define the objective families this world uses.

| Objective family | World example | First introduced |
| --- | --- | --- |
| Collect tiles | TBD | TBD |
| Clear blockers | TBD | TBD |
| Capture fragments | TBD | TBD |
| Drop objects | TBD | TBD |
| Charge object | TBD | TBD |
| Rare spawn | TBD | TBD |
| Event gather | TBD | Event |

Normal levels should usually use 1 to 2 objectives. Challenge or event levels
can use 3 once the world mechanics are established.

## Decor Capture Rules

Define how decor appears and is collected in this world.

Capture methods:

- adjacent matches;
- drops to capture zones;
- blocker/layer clears;
- special tile hits;
- charged objects;
- timed rare spawns;
- event-only capture rules.

For each method, define:

- board object appearance;
- player action;
- feedback states;
- reward result;
- failure/loss behavior.

## Room Or Showcase

Each world needs a themed room or showcase space. It is not a neutral global
home.

### Room Fantasy

Describe the room in one paragraph.

### Room Zones

| Zone | Compatible items | Notes |
| --- | --- | --- |
| TBD | TBD | TBD |
| TBD | TBD | TBD |
| TBD | TBD | TBD |
| TBD | TBD | TBD |
| TBD | TBD | TBD |

### Spatial Balance

Define how powerful items take more room space:

- large anchor zones;
- blocked subslots;
- statement placements;
- Diva placement;
- category compatibility;
- zone scarcity.

Stacking bonuses is allowed, but players should need to solve the room layout
to stack powerful items efficiently.

## Active Loadout Plan

Use the first-eight-world progression from `ROOM-SYSTEM.md` unless a later
design changes it.

| Progress point | Active item slots | World-specific note |
| --- | ---: | --- |
| World start | TBD | TBD |
| Mid-world | TBD | TBD |
| World end | TBD | TBD |
| Diva slot | TBD | TBD |

Define:

- when active powers unlock;
- when the Diva slot matters;
- how many build choices the world expects;
- which perk families the world supports.

## Decor Catalog Plan

Every world needs enough decor to support collection, room style, set bonuses,
upgrades, and events.

MVP target for a launch world:

- 25 to 40 decor items;
- at least 3 rarity tiers;
- one Diva;
- 2 to 3 named sets;
- tiny/small/medium/large/statement/Diva size coverage;
- active and passive item examples;
- swatches or variants for a subset of items.

### Starter Decor Table

| Item | Category | Size | Rarity | Role |
| --- | --- | --- | --- | --- |
| TBD | TBD | TBD | TBD | TBD |
| TBD | TBD | TBD | TBD | TBD |
| TBD | TBD | TBD | TBD | TBD |
| TBD | TBD | TBD | TBD | TBD |
| TBD | TBD | TBD | TBD | TBD |

## Sets And Aesthetic Thresholds

Each world should define 2 to 3 named sets.

Threshold model:

- 2 placed items: first meaningful utility or cosmetic detail;
- 4 placed items: stronger identity and visible room treatment;
- 6+ placed items: main gameplay bonus and prestige treatment.

### Set Template

**Set name:** TBD  
**Fantasy:** TBD  
**Items:** TBD  
**2-piece bonus:** TBD  
**4-piece bonus:** TBD  
**6+ bonus:** TBD  
**Visual room effect:** TBD  
**Event relevance:** TBD

## Diva Item

Every world should define one Diva candidate before the decor catalog is final.

| Field | Answer |
| --- | --- |
| Diva name | TBD |
| Category | TBD |
| Size/footprint | TBD |
| Room animation | TBD |
| Board entrance/effect | TBD |
| Active Diva power | TBD |
| Fragment source | TBD |
| Very rare full drop eligibility | TBD |
| Duplicate behavior | TBD |
| Set relationship | TBD |

### Diva Rules

- Diva item must be prestigious and animated.
- Strongest gameplay effect requires the active Diva slot.
- Acquisition should mix milestone fragments, random fragments, and rare
  full-item drops unless the world has a specific reason to differ.
- Diva should not be required for normal progression.

## Level Progression Guideline

Define the level range and learning curve.

| Band | Levels | Goals |
| --- | ---: | --- |
| Tutorial | TBD | Basic world language |
| Early collection | TBD | First decor and first set threshold |
| Capture expansion | TBD | More capture rules and blockers |
| Buildcrafting | TBD | Room powers, upgrades, and stronger sets |
| Diva tease | TBD | Diva fragments and rare spawns |
| Event bridge | TBD | First event hook |

### Onboarding Critical Path

Define the first 10 to 15 levels:

1. TBD.
2. TBD.
3. TBD.
4. TBD.
5. TBD.

## Event Concepts

Each world should define at least 3 event concepts:

| Event | Fantasy | Mechanics | Rewards |
| --- | --- | --- | --- |
| TBD | TBD | TBD | TBD |
| TBD | TBD | TBD | TBD |
| TBD | TBD | TBD | TBD |

Event concepts should include:

- limited decor;
- Event Currency;
- replay hooks;
- optional leaderboard surface;
- room or Diva tie-in;
- rerun plan.

## UI Guidelines

Define the world-specific UI language:

- panel style;
- icon treatment;
- objective tray style;
- reward reveal style;
- room editor skin;
- event screen skin;
- collection book treatment;
- social card treatment.

Required screens:

- world map or level list;
- level pre-start with room powers;
- match board;
- reward screen;
- item reveal card;
- room editor;
- collection book;
- Diva progress panel;
- event panel.

## Economy And Rewards

Use the shared economy unless explicitly approved otherwise:

- Style Stars from level score;
- rating stars for 1-3 level completion;
- World Tokens for world-specific upgrades;
- Fragments for items and Diva progress;
- Event Currency for limited events;
- Gems for optional cosmetics, convenience, bundles, and permanent access to
  rotating aesthetic bundles.

Define:

- world token name, if themed;
- first-clear rewards;
- replay rewards;
- milestone rewards;
- Diva fragment milestones;
- event reward tracks;
- loss reward behavior.

## Monetization Boundaries

Allowed:

- optional rewarded ads in low-pressure moments;
- cosmetic variants;
- room skins;
- board frames;
- supporter cosmetics;
- permanent access to rotating aesthetic bundles when paired with gameplay
  unlocks.

Avoid:

- paid-only dominant gameplay power;
- forced ads;
- aggressive failure popups;
- paid-only leaderboard dominance;
- limited decor with no earn path or rerun clarity.

## Social And Showcase Direction

Define the world social card:

- room snapshot;
- style score;
- active set badges;
- Diva status;
- favorite item;
- event badge;
- friend/cohort comparison.

The world room must remain readable when scaled to a small card.

## MVP Checklist

Before implementation, confirm:

- world name and unlock order;
- palette and visual rules;
- 6 readable core tiles;
- 3 core specials;
- 3 to 4 blockers/elements;
- 3+ objective families;
- 25 to 40 decor items;
- one room/showcase shell;
- hybrid placement zones and subslots;
- active slot plan;
- Diva item;
- 2 to 3 named sets;
- 2/4/6+ threshold logic;
- Style Stars and rating stars usage;
- one event prototype;
- social showcase card;
- unresolved open questions are listed.

## Open Questions

Use this section to record unresolved world-specific decisions:

1. TBD.
2. TBD.
3. TBD.
