# AESTHETICA Room System

## Purpose

Rooms are AESTHETICA's main personalization and buildcrafting surface. A room is
not a generic home-renovation screen; it is a world-owned aesthetic showcase
where captured decor becomes visible collection progress, gameplay power, social
identity, and long-term progression.

The player should understand this relationship immediately:

1. I captured decor from a themed match-3 world.
2. I placed it in that world's room or showcase.
3. The room changed my future levels through active powers and set bonuses.
4. My style score, collection depth, and showcase status improved.

Rooms must stay readable on mobile while still allowing strategic composition.
The room itself is a balance layer: powerful items usually take more physical
space, occupy stronger anchor positions, or block nearby subslots.

## Design Pillars

- **Rooms are builds:** placed decor is both visual expression and mechanical
  progression.
- **Worlds own identity:** each world has its own themed room, decor catalog,
  sets, Diva, UI mood, and showcase space.
- **Color cohesion matters:** items from different aesthetics can still create
  perks when their color tags match.
- **Spatial balance first:** room footprint is the primary limiter for strong
  items, not abstract caps or a visible rarity budget.
- **Stacking is fun:** players can build toward focused strategies; rebalance
  individual items, footprints, affinity, or event rules instead of forbidding
  stacked bonuses by default.
- **Mobile clarity:** placement, active powers, set progress, and score changes
  must be legible at phone size.
- **Collection before monetization:** paid options may support expression or
  convenience, but no room purchase should be required for core progression.

## World-Specific Rooms

Each aesthetic world owns at least one room shell or showcase. The room should
feel like a complete style fantasy, not a neutral container.

| World | Room/showcase direction | Room role |
| --- | --- | --- |
| Y2K Mall | Glossy lounge, mall atrium, boutique display shelves, chrome, lilac, pink glass, neon, soft TV glow | First room, first build, first Diva chase |
| Kawaii Cafe | Pastel dessert cafe, bear chairs, bunny mugs, strawberry milk, plush counters, rounded UI | Sweet collectible and combo-helper builds |
| Botanical Loft | Sunlit plant apartment, rattan, terracotta pots, hanging greenery, wellness corners | Growth, recovery, and event-friendly builds |
| Midnight Edge | Dark glam bedroom or underground lounge, vinyl, chains, chrome, neon red/purple | Comeback, blocker, and high-risk build identity |
| Soft Minimal | Gallery apartment, warm whites, stone, glass, subtle blush, sparse luxury | Precision, efficiency, and clean utility builds |
| Cyber Studio | Cute-premium tech setup, transparent monitors, keyboards, holograms, pixel charms | Targeting, reroll, special setup, and tech builds |
| Cat Condo | Cozy luxury pet apartment / cat cafe, cat trees, velvet cushions, fish bowls, sunbeams | Companion, comfort, capture, and collection builds |
| Maximalist Dreamhouse | Pattern mixing, gallery walls, funky furniture, saturated jewel tones, curated clutter | High-density stacking and collector-core builds |

The first Y2K Mall Diva is **Plasma TV**. It should be a large animated tech
centerpiece with screen glow, ambient lighting, profile/showcase prestige, and a
controlled starting-board perk.

## No Generic Global Home

The primary surface is not a global home that mixes everything by default.
AESTHETICA is about collecting inside strong aesthetic worlds, so the default
experience should route players into the current world's room or showcase.

Cross-world mixing can exist later as a special feature:

- profile showcase rooms;
- seasonal exhibitions;
- advanced personalization unlocks;
- social room cards;
- special challenge prompts.

Mixed rooms should not replace world-owned rooms as the core progression surface.

## Hybrid Spatial Placement

Rooms use hybrid spatial placement: authored zones and subslots with limited
freedom inside production-safe boundaries. This is neither a pure grid inventory
nor a fully freeform sandbox editor.

Recommended structure:

- each room shell defines authored zones;
- each zone accepts compatible item categories and size classes;
- zones can contain one large item or several smaller subslot items;
- some items reserve the whole zone;
- very large items can block nearby subslots;
- wall, floor, surface, ambient, and showcase zones have distinct rules;
- preview states show fit, conflicts, set progress, and style-score changes.

The result should feel like arranging a real room, simplified enough for mobile
input and content production.

## Authored Zones And Subslots

| Zone type | Examples | Typical use |
| --- | --- | --- |
| Floor anchor | couch, rug, table, plant, display stand | Large visual identity and major perks |
| Wall anchor | poster, mirror, neon sign, shelf, frame | Objective, score, reveal, or set progress |
| Surface | table, vanity, counter, shelf | Tiny/small collectibles and capture perks |
| Lighting | lamp, candle, neon, ambient fixture | Special creation and charge perks |
| Tech | TV, monitor, phone station, console | Targeting, special tiles, reroll effects |
| Statement | Diva, sculpture, throne, fountain, stage prop | Signature power and social prestige |
| Ambient | fog, sparkles, reflections, pets, sound objects | Cosmetic mood and event/world affinity |

Subslots allow dense curation without visual clutter:

- a shelf may hold several tiny collectibles;
- a table may hold one small lamp plus two tiny objects;
- a wall group may hold one medium mirror or multiple small posters;
- a floor corner may hold one large plant or two medium decor pieces;
- a statement zone may accept only one Diva or large centerpiece.

## Item Size Classes

| Size | Placement behavior | Power expectation |
| --- | --- | --- |
| Tiny | Fits on shelves, trays, walls, or surfaces; can share subslots | Narrow perks, set filler, variants |
| Small | Shares some zones with other small/tiny items | Simple passives or focused utility |
| Medium | Uses a primary subslot or half-zone | Clear build direction |
| Large | Reserves a zone or blocks nearby subslots | Strong perk, set anchor, major visual |
| Statement | Uses a premium anchor, may reshape room mood | Legendary/Diva-level identity |
| Diva | One active Diva slot; usually large or statement footprint | Bespoke animation, prestige, signature power |

Size class should be visible on the item card and placement preview. The player
should learn that bigger pieces bring stronger identity but reduce arrangement
flexibility.

## Large And Powerful Item Balance

Powerful items are usually physically bigger and take more room space. This is
the primary limiter for high-impact perks.

Balance levers:

- larger footprint;
- premium zone requirement;
- blocked neighboring subslots;
- category compatibility;
- active slot requirement;
- world affinity;
- upgrade cost;
- drop rate and fragment pacing;
- event-specific tuning;
- perk value adjustment.

Do not default to hard category caps or a visible rarity budget. Designers may
keep an internal hidden power score for analytics and tuning, but players should
experience balance through room composition, not spreadsheet-like capacity math.

## Active Loadout Slots

Placed items can contribute to style score and sets, but only equipped active
items apply individual gameplay perks. Active slots keep builds readable.

Initial active-slot pacing:

| World | Active item slots | Notes |
| --- | ---: | --- |
| Y2K Mall | 2 to 3 | Teaches first room powers and Plasma TV Diva progression |
| Kawaii Cafe | 4 | Supports early set and perk synergy |
| Botanical Loft | 5 | Opens stronger specialization |
| Midnight Edge | 6 | Midgame buildcrafting baseline |
| Soft Minimal | 7 | More room for upgraded and rarer items |
| Cyber Studio | 7 | Adds tech build options without increasing slot count |
| Cat Condo | 8 | Full first-arc loadout begins |
| Maximalist Dreamhouse | 8 | Full first-arc loadout with high-density placement fantasy |

The long-term default is 8 normal active item slots plus one Diva slot. More
slots should require UI and balance proof before becoming standard.

## Diva Slot

The Diva slot is separate from normal active slots. A Diva can be placed as a
prestige item, but its strongest gameplay behavior requires occupying the active
Diva slot.

Diva rules:

- one active Diva slot;
- unlock late World 1 or early World 2 after normal active powers are taught;
- bespoke room animation;
- unique board entrance or activation effect;
- profile and social showcase treatment;
- fragment milestone path plus rare full-item drop chance;
- not mandatory for normal progression.

First implementation target: **Plasma TV** in Y2K Mall.

## Set Activation

Set bonuses come from placed items, not only active items. This lets players
benefit from coherent room curation while keeping individual active powers
limited.

Starting activation model:

| Threshold | Effect direction |
| --- | --- |
| 2 placed items | First meaningful aesthetic or named-set bonus |
| 4 placed items | Stronger bonus plus visible room detail |
| 6+ placed items | Main identity bonus, enhanced visual treatment, prestige progress |

Named sets can use the same 2/4/6+ structure. Diva sets require the Diva item to
be placed, while the strongest Diva gameplay effect requires the active Diva
slot.

Example set directions:

- Y2K Mall Bubblegum Lounge: special tile charge and neon room glow.
- Y2K Mall VIP After Hours: event currency and rare-spawn support.
- Kawaii Cafe Strawberry Booth: combo helper and dessert display animation.
- Botanical Loft Sun Shelf: growth, recovery, and plant-light animation.
- Midnight Edge Vinyl Lounge: comeback bonuses and neon shadow treatment.
- Cyber Studio Desk Array: targeting, rerolls, and powered LED visuals.

## Aesthetic Thresholds

Every placed item carries one or more aesthetic tags. A room can activate
aesthetic thresholds based on placed matching tags.

Baseline rule:

- 2 matching aesthetic items: minor utility and tag badge;
- 4 matching aesthetic items: stronger bonus and visible room treatment;
- 6+ matching aesthetic items: primary aesthetic identity bonus.

Focused aesthetic stacking should be efficient. Mixed rooms are allowed, but
they should usually trade maximum world affinity for broader personalization.

## Color Match Perks

Color matching is a separate cohesion layer from world aesthetics and named
sets. Items from different worlds can still activate bonuses when they share
color tags such as pink, chrome, black, gold, aqua, lilac, pearl, neon, or
pastel.

Design rules:

- color tags can activate from placed items across different aesthetics;
- color-match perks should be lighter than full world set bonuses unless a
  challenge or event explicitly boosts them;
- color perks help mixed rooms feel intentional instead of inefficient;
- color-match progress should appear beside set and aesthetic threshold badges;
- active item slots still determine which individual item perks are equipped.

Example color perks:

| Color match | Possible perk |
| --- | --- |
| 2 pink items | Small bonus to heart, charm, or comfort-linked effects |
| 4 chrome items | Slightly stronger special-tile charge or tech targeting |
| 4 black items | Minor comeback or blocker-clear utility |
| 6+ pastel items | Visible room softness effect plus combo or event utility |
| 6+ neon items | Room glow treatment plus special-creation support |

Color matching should support cross-world creativity without replacing the
strongest same-world room identity.

## Style Score

Style score measures room collection and curation. It should unlock rewards,
social status, challenge eligibility, and room upgrades, but it should not be
the only measure of gameplay power.

Inputs:

- placed item count;
- item rarity;
- item upgrades;
- item size;
- set thresholds;
- aesthetic thresholds;
- color-match thresholds;
- Diva ownership and placement;
- room shell upgrades;
- collection milestones;
- challenge badges or showcase likes.

MVP rule: Style score should use item/set data only. That includes item
ownership, rarity, upgrades, placed item count, Diva status, room upgrades, and
set/color/aesthetic threshold bonuses. Placement quality should not be part of
the MVP score.

Placement quality can become a later system, such as Room Harmony or Curation
Bonus, once the room editor has enough feedback to make those judgments feel
clear and fair.

Style score should be separate from:

- **Style Stars:** the main earned currency derived from level score;
- **rating stars:** the separate 1-3 completion rating for levels.

There are no Coins and no Style Points.

## Room Progression

Room progression represents mastery of a world's aesthetic.

Progression track:

1. unlock room shell;
2. place first captured item;
3. unlock active loadout;
4. activate first 2-item set or aesthetic threshold;
5. expand authored zones;
6. unlock more active slots through world progression;
7. upgrade room shell, lighting, background, and surfaces;
8. chase Diva item and prestige variants;
9. unlock showcase card and social features;
10. enter room challenges and leaderboard surfaces.

Room upgrades should add both function and visible change. Avoid upgrades that
are only invisible percentage increases.

## Upgrade Costs

Room upgrades use the restrained economy from the core design:

| Cost type | Source | Room use |
| --- | --- | --- |
| Style Stars | Level score conversion, quests, gifts | Routine room upgrades, zone unlocks, basic placement improvements |
| World Tokens | World levels and world quests | World-specific shells, themed zones, set upgrade gates |
| Fragments | Captures, duplicates, rewards | Item unlocks, item upgrades, Diva progress, variant progress |
| Event Currency | Event levels and quests | Limited room decor and event showcase upgrades |
| Gems | Optional premium purchase and limited free grants | Cosmetics, convenience, variants, supporter items |

Upgrade examples:

- unlock an extra shelf subslot with Style Stars;
- upgrade Y2K Mall neon lighting with Y2K World Tokens;
- upgrade Plasma TV animation with Plasma TV fragments;
- unlock a seasonal room card frame with event currency;
- buy optional cosmetic variants with Gems.

No Coins or Style Points should be introduced.

## Off-Aesthetic World Affinity

World affinity is a placeholder balance rule for later tuning. It should make
same-world rooms feel strong without making mixed collections feel invalid.

Possible direction:

- same-world item in matching world: full effect;
- off-world item with generic perk: mostly full effect;
- off-world aesthetic-specific set bonus: reduced or inactive in some modes;
- event rules can temporarily boost or normalize specific aesthetics;
- UI must show affinity before level start.

Final affinity tuning is open until the first-eight-world item catalogs are
designed and tested against mixed-room builds.

## Social Showcases

Social should reward taste and collection without forcing hard PvP pressure into
the core game.

Showcase surfaces:

- current world room card;
- favorite Diva highlight;
- set completion badges;
- style score milestone frame;
- friend visits and likes;
- asynchronous style leaderboard;
- event-specific showcase cards;
- shareable room snapshot.

Social cards should show the world, style score, active set badges, active Diva,
and a clean room image. They should not expose a complex stat sheet by default.

## Room Challenges

Room challenges are curation goals that use the placement and collection system.
They should begin as solo or asynchronous activities before becoming heavily
competitive.

Challenge formats:

- reach a target style score with limited zones;
- build around a required Diva;
- activate a 4-piece or 6+ set threshold;
- create a room using only captured items from one world;
- maximize a perk category such as capture or combo;
- decorate for a weekly aesthetic prompt;
- submit a showcase card for likes or ranking.

Rewards can include Style Stars, World Tokens, fragments, event currency,
variants, badges, and showcase frames.

## UI Requirements

Room UI must make build state clear at a glance.

Required surfaces:

- room view with authored zones and visible placed items;
- placement drawer filtered by category, size, world, set, rarity, and owned
  status;
- item card showing size, category, world, rarity, active/passive status, perk,
  set tags, aesthetic tags, upgrade state, and source;
- active loadout tray with normal slots plus Diva slot;
- set and aesthetic threshold panel;
- color-match perk panel;
- style score panel with clear delta preview;
- placement preview for fit, conflicts, blocked subslots, and expected bonuses;
- pre-level room power summary;
- room upgrade panel with Style Stars, World Tokens, and Fragments costs;
- social showcase preview.

Use icons and compact labels where possible. Avoid large explanatory text inside
the room surface.

## Mobile Readability

Room editing must work on small screens.

Requirements:

- large enough touch targets for zones and subslots;
- zoom or focus mode for dense shelves and surfaces;
- clear selected, compatible, blocked, and conflict states;
- no overlapping item labels or tooltips;
- active loadout summary readable without scrolling during pre-level flow;
- set threshold progress shown as 2/4/6+ badges;
- item sizes indicated visually before placement;
- high-contrast state treatment for glossy worlds like Y2K Mall;
- room snapshot still readable when scaled into a social card.

The player should never need pixel-precise dragging to place an item correctly.

## MVP Room Requirements

The MVP should prove the room loop, not the full housing game.

Required MVP scope:

- one Y2K Mall room shell;
- authored hybrid zones and subslots;
- 25 to 40 Y2K decor items;
- tiny, small, medium, large, statement, and Diva size handling;
- active loadout with at least 2 to 3 normal slots;
- visible locked future active slots up to the 8-slot first-arc target;
- one Diva slot surfaced as locked or unlockable;
- Plasma TV as the prototype Y2K Mall Diva;
- at least one 2/4/6+ set or aesthetic threshold path;
- style score calculation and visible progression;
- room upgrade costs using Style Stars, World Tokens, and Fragments;
- pre-level active power summary;
- room challenge prototype or style-score goal;
- social showcase card prototype;
- no generic global home as the primary screen;
- no Coins, no Style Points, no pay-to-win room power.

## Open Questions

1. Should the Diva slot unlock in late World 1 or at the start of World 2?
2. How many authored zones should the first Y2K Mall room have at launch?
3. What is the minimum room shell upgrade path needed for MVP retention?
4. How strongly should off-aesthetic world affinity affect individual perks,
   set bonuses, and aesthetic thresholds?
5. Should cross-world mixing unlock through account level, room prestige, or
   special showcase challenges?
6. What room challenge format best proves curation without needing social scale?
7. How much of the room editor should support drag placement versus tap-to-slot?
8. What analytics are needed to tune spatial footprint balance without exposing
    a visible rarity budget?
