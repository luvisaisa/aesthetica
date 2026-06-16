# AESTHETICA Decor System

## Purpose

Decor is the bridge between match-3 play and room buildcrafting. Players earn
items, fragments, swatches, and upgrade progress from levels, then place decor
in rooms to express an aesthetic and shape future gameplay.

This document defines the item data model, category rules, rarity, perk pools,
sets, upgrades, economy hooks, and balance guardrails for production design.

## Design Goals

- Make every meaningful item feel like a collectible object, not generic gear.
- Let rooms act as builds while staying readable on mobile.
- Use physical room footprint as the primary power limiter.
- Allow strategic stacking when players deliberately build around a perk theme.
- Keep monetization optional, supportive, and non-pay-to-win.
- Keep randomization transparent enough that players trust item progression.

## Item Schema

Every decor item should eventually define:

| Field | Purpose |
| --- | --- |
| `item_id` | Stable unique ID for save data, drops, analytics, and localization |
| `display_name` | Player-facing name |
| `world` | Source world, such as Y2K Mall |
| `aesthetic_tags` | Style tags used for sets, affinity, search, and challenges |
| `category` | Placement and perk category |
| `size_class` | Room footprint and placement pressure |
| `footprint` | Specific zone, subslot, or blocked-neighbor requirements |
| `rarity` | Common, Uncommon, Rare, Epic, Legendary, or Diva |
| `drop_type` | Full item, fragment, swatch, blueprint, event item, or Diva progress |
| `unlock_sources` | Levels, milestones, events, shop, collection rewards, or crafting |
| `fixed_identity_perk` | Authored base perk that preserves item identity |
| `random_perk_slots` | Optional weighted perk rolls |
| `active_effect` | Equipped gameplay effect, if any |
| `passive_effect` | Always-on collection, room, set, or economy effect, if any |
| `trigger` | Start, match, capture, objective, event, end of level, or showcase |
| `scaling` | Upgrade, rarity, affinity, set, or event scaling rules |
| `set_membership` | Named sets and threshold contribution |
| `variant_list` | Swatches, finishes, animation states, or seasonal recolors |
| `duplicate_behavior` | Fragment conversion, upgrade progress, refinement, or prestige |
| `upgrade_path` | Costs, levels, visual changes, perk evolution, and caps |
| `economy_hooks` | Style Stars, Gems, World Tokens, Event Currency, and Fragments |
| `monetization_eligibility` | Whether it can appear in premium, support, or convenience offers |
| `readability_notes` | Board, room, animation, VFX, and accessibility constraints |

## Item Categories

Categories support placement, perk pools, room challenges, and search filters.

| Category | Examples | Typical perk themes |
| --- | --- | --- |
| Lighting | Lamps, neon signs, candles | Special creation, charge, reveal, combo glow |
| Seating | Sofas, chairs, thrones | Move economy, comeback help, score stability |
| Surface | Tables, shelves, vanities | Capture, fragments, upgrade materials |
| Wall | Posters, mirrors, frames, signs | Objective help, hidden-object reveal, score |
| Floor | Rugs, flooring, mats | Starting board, blocker, zone control |
| Plant/Ambient | Plants, plush, pets, ambience | Event currency, world affinity, passive style |
| Tech | TVs, monitors, phones, speakers | Targeting, special tiles, rerolls, board setup |
| Collectible | CDs, bags, small displays, charms | Fragment odds, collection, set glue |
| Statement | Large rare pieces | Signature active effects, prestige, set anchors |
| Diva | Top-tier animated statement items | Bespoke power, showcase identity, special rules |

## World and Aesthetic Tags

Each item can have multiple tags:

- source world: `y2k_mall`, `kawaii_cafe`, `botanical_loft`,
  `midnight_edge`, `soft_minimal`, `cyber_studio`, `cat_condo`,
  `maximalist_dreamhouse`;
- visual style: `chrome`, `pastel_glass`, `velvet`, `plush`, `rgb`;
- gameplay role: `capture`, `combo`, `event_currency`, `special_creation`;
- set family: `bubblegum_lounge`, `mall_rat_royalty`;
- season or event: `summer_drop_01`, `diva_spotlight`;
- availability: `core`, `limited`, `rerun`, `supporter_cosmetic`.

Tags should drive filtering, set thresholds, affinity rules, room challenges,
and event eligibility. Tags should not replace authored item identity.

## Rarity Ladder

| Rarity | Role | Perk shape |
| --- | --- | --- |
| Common | Room filling, first sets, early upgrades | Small simple passives |
| Uncommon | Early specialization | Conditional or slightly stronger passives |
| Rare | Build direction | Clear capture, objective, or score utility |
| Epic | Set anchor | Distinct effects with visible play impact |
| Legendary | Major chase | Strong identity, animation, prestige, rare variants |
| Diva | Top-tier collectible | Bespoke behavior, social status, signature power |

Rarity should create excitement without making lower-rarity items obsolete.
Common and Uncommon items can remain useful through set thresholds, small
footprints, efficient stacking, and cheap upgrades.

## Fixed Identity Perks

Every functional item needs an authored identity perk. This keeps items
recognizable even when random perks, upgrades, or variants differ.

Examples:

- Bubble Lamp: increases star-special creation in Y2K Mall levels.
- Glass Coffee Table: once per level, adjacent captures count extra.
- Designer Shopping Bags: Shopping Bag specials collect extra fragments.
- Plasma TV: starts a level with a controlled special-tile advantage.

Identity perks can be active or passive. They should be simple enough to show
clearly on an item card.

## Weighted Randomized Perks

Some items can roll additional perks from controlled pools. Randomized perks
create build variety, duplicate value, and replay interest, but should not be
required for normal progression.

Rules:

- Random perks are optional data on top of fixed identity perks.
- Pools are filtered by category, world, rarity, item size, and upgrade state.
- Higher rarity unlocks stronger weights or unusual effects, not mandatory
progression gates.
- Rolls should be visible before the player spends reroll resources.
- Reroll, lock, or refinement costs must be transparent.
- Normal levels should never require a specific random roll.
- Random perks should avoid hidden pity, opaque odds, or pay-only rerolls.

Example weight model:

| Rarity | Minor pool | Standard pool | Major pool | Exotic pool |
| --- | ---: | ---: | ---: | ---: |
| Common | 80% | 20% | 0% | 0% |
| Uncommon | 55% | 40% | 5% | 0% |
| Rare | 35% | 50% | 15% | 0% |
| Epic | 20% | 45% | 30% | 5% |
| Legendary | 10% | 35% | 40% | 15% |
| Diva | 0% | 25% | 45% | 30% |

Exact weights are tuning data, not player-facing promises unless shown in a
drop or refinement UI.

## Perk Pools

Perk pools should be typed so balance and UI remain predictable.

| Pool | Examples |
| --- | --- |
| Combo | Cascade score, combo meter charge, chain bonuses |
| Special creation | Line, burst, color clear, world-special odds |
| Capture | Extra hit value, fragment bonus, rare-object targeting |
| Starting board | Spawn one special, clear one blocker, charge one meter |
| Move economy | Small move refund chance, near-win rescue, efficiency bonus |
| Objective | Bonus progress against blockers, drops, charge goals, collects |
| Event economy | Event Currency bonus, event object spawn, event fragment boost |
| World affinity | Matching-world bonuses and off-aesthetic behavior |
| Set synergy | Threshold scaling, set-specific triggers, Diva set boosts |
| Prestige | Animation, profile flair, room showcase, leaderboard treatment |

Perks should state:

- trigger timing;
- affected mode or world;
- base value;
- upgrade scaling;
- stacking behavior;
- whether the effect is active, passive, set-based, or event-only.

## Active and Passive Effects

Active effects are equipped in active item slots and directly affect levels.
Passive effects can apply through collection, room placement, set completion,
style score, or cosmetics.

Active examples:

- start with one special tile;
- first captured decor object needs one fewer hit;
- Shopping Bag specials collect adjacent fragments;
- large cascades have a small move-refund chance;
- a Diva item triggers a once-per-level signature effect.

Passive examples:

- increase room style score;
- contribute to a 2/4/6 set threshold;
- unlock a swatch, animation, or profile badge;
- improve event currency after placement;
- add a visual room effect;
- increase fragment conversion from duplicates.

Active slots scale across the first eight worlds:

| World | Normal active slots |
| --- | ---: |
| Y2K Mall | 2 to 3 |
| Kawaii Cafe | 4 |
| Botanical Loft | 5 |
| Midnight Edge | 6 |
| Soft Minimal | 7 |
| Cyber Studio | 7 |
| Cat Condo | 8 |
| Maximalist Dreamhouse | 8 |

The Diva slot is separate. It should unlock after the player understands normal
active powers and has seen Diva progress, likely late World 1 or early World 2.

## Size and Room Footprint

Spatial footprint is the primary limiter for item power. The room is the build
surface, so balance should come from what the player can physically fit and
activate, not from visible abstract budget math.

| Size | Placement behavior | Balance role |
| --- | --- | --- |
| Tiny | Fits on shelves, surfaces, clustered subslots | Efficient set glue, narrow perks |
| Small | Fits many standard subslots | Flexible build filler |
| Medium | Uses normal anchor spaces | Baseline functional decor |
| Large | Takes full zones or blocks nearby subslots | Stronger effects with room pressure |
| Statement | Dominates a zone or room focal point | High-impact power and prestige |
| Diva | Bespoke statement footprint plus Diva slot | Signature power, animation, social value |

Powerful items are usually physically bigger. Large, Statement, and Diva items
can block nearby placement, restrict category compatibility, or require special
zones. Small items can stack more easily but should usually carry narrower or
more conditional effects.

## Diva Items

Diva items are aspirational, animated, socially visible decor with special
behavior. They are not just a higher number on the same item ladder.

Diva traits:

- bespoke room animation;
- unique board entrance, activation, or VFX;
- one active Diva slot separate from normal active slots;
- strong but controlled signature effect;
- world or set lore connection;
- profile, showcase, or leaderboard treatment;
- rare variants or seasonal recolors;
- duplicate conversion into high-value progress.

The first Y2K Mall Diva is **Plasma TV**.

Plasma TV direction:

- animated screen glow and ambient room light;
- prestige showcase/profile treatment;
- starting-board perk such as one charged or themed special tile;
- guaranteed fragment milestones in Y2K Mall first clears;
- random fragment drops from eligible play;
- very rare full-item drop chance from any level;
- extra fragment opportunities from Y2K Mall events.

## Drops, Fragments, and Duplicates

Decor can enter the player economy through:

- full item drops;
- item-specific fragments;
- blueprints;
- swatches or variants;
- duplicate conversion;
- event milestones;
- shop or support offers when allowed by guardrails.

Fragment rules:

- guaranteed first-clear milestone levels can award specific fragments;
- random fragments can drop from eligible levels and replay modes;
- any level can have a very rare chance to drop a full Diva item directly;
- event and world content can increase relevant fragment chances;
- full item unlocks generally require a win;
- fragments, Event Currency, and low-stakes progress can be partially retained
  on losses depending on mode.

Duplicate rules:

- duplicate normal items convert to item fragments or upgrade progress;
- duplicate swatches can convert to variant dust, fragments, or Style Stars;
- duplicate Diva items convert to high-value fragments, prestige variants,
  animation progress, or special upgrade materials;
- duplicates should feel useful without becoming the only upgrade path.

## Upgrades

Upgrades should improve function and visible style.

Upgrade steps can include:

1. unlock item;
2. improve identity perk value;
3. unlock swatch or material variant;
4. unlock room detail or animation;
5. unlock set synergy;
6. unlock profile, showcase, or prestige treatment;
7. refine a random perk where allowed.

Upgrade costs can use Style Stars for routine upgrades, World Tokens for
world-specific progression, Fragments for item-specific improvement, Event
Currency for limited event upgrades, and Gems only for optional convenience or
cosmetic acceleration.

Avoid pure percentage ladders as the only expression of progress.

## Swatches and Variants

Variants are cosmetic or lightly functional alternate appearances.

Variant types:

- color swatches;
- material finishes;
- animated states;
- seasonal recolors;
- prestige borders;
- world remix variants;
- supporter cosmetics.

Variant rules:

- swatches can drop as board rewards, event rewards, or collection milestones;
- paid swatches should not contain dominant gameplay power;
- variants may change tags for room challenges or set cosmetics;
- gameplay identity should remain attached to the base item unless the variant
  is explicitly designed as a separate item.

## Sets

Sets reward coherent collection and room placement. They should encourage
aesthetic identity without invalidating mixed rooms.

Set types:

- visual set;
- gameplay set;
- event set;
- hybrid set;
- Diva set.

Thresholds:

| Threshold | Role |
| --- | --- |
| 2 placed items | Small utility or cosmetic detail |
| 4 placed items | Stronger identity bonus and visible room effect |
| 6+ placed items | Main set gameplay bonus and prestige treatment |

Named sets can define exact threshold rules. A 6+ threshold can mean six placed
items or a complete set, depending on the collection size.

Diva set rules:

- the Diva item must be placed to unlock Diva set visuals;
- the strongest Diva gameplay effect requires the active Diva slot;
- Diva sets can add prestige animation at 6+ or completion;
- Diva sets should not be required for normal progression.

## World Affinity and Off-Aesthetic Handling

World affinity is the placeholder system for how matching-world decor performs
inside a world.

Initial direction:

- matching-world items and sets are most efficient in their own world;
- generic active perks retain most of their value everywhere;
- off-aesthetic set bonuses may be reduced in some worlds;
- off-aesthetic individual perks may be reduced only if testing shows runaway
  mixed-world builds;
- reductions should be explained as affinity, not punishment;
- room challenges can explicitly reward cross-aesthetic creativity.

Decision needed: after the first-eight-world item catalogs are designed, choose
whether off-aesthetic affinity affects set bonuses, individual perks, or both.

## Economy Hooks

The decor system uses the current currency set:

| Currency | Decor use |
| --- | --- |
| Style Stars | Main earned currency from level score; routine upgrades, basic crafting, low-tier shop |
| Gems | Premium currency; optional cosmetics, convenience, shop refreshes, energy, event offers |
| World Tokens | World item upgrades, world crafting, world collection tracks |
| Event Currency | Limited event shops, milestones, event upgrades, rerun rewards |
| Fragments | Item unlocks, upgrades, duplicates, Diva progress |

Rating stars are separate 1-3 level ratings and are not spendable currency.
There are no Coins and no Style Points.

Economy rules:

- Style Stars are the main earned soft currency.
- Spending should not block basic level progression.
- World Tokens keep world collections coherent.
- Fragments make long-term item progress visible.
- Gems should buy optional expression or convenience, not dominant power.
- Event Currency should have fair free paths and clear rerun handling.

## Monetization Guardrails

Monetization should support expression, convenience, and collection without
pay-to-win pressure.

Allowed:

- cosmetic room skins;
- premium swatches and variants;
- animation packs;
- support packs with badges and non-mandatory decor;
- seasonal passes with free and premium tracks;
- shop refreshes;
- extra event attempts;
- convenience bundles;
- optional rewarded ads.

Avoid:

- paid-only dominant gameplay power;
- hard paywalls for core worlds;
- opaque collection odds;
- paid rerolls required for competitive builds;
- forced ads;
- aggressive failure prompts;
- limited items with no earn path or rerun clarity;
- leaderboard pressure built around spending.

Paid items can reduce friction or preserve access to rotating aesthetic bundles,
but the core collection loop should still require play to unlock, upgrade, or
fully realize item value.

## Balancing Rules

- Balance high power primarily through room footprint.
- Powerful items are usually larger or more spatially demanding.
- Strategic stacking is allowed and should feel fun.
- Do not default to hard caps on bonus categories.
- Do not expose a visible rarity budget at launch.
- Keep an internal hidden power score for analytics and tuning.
- Rebalance by adjusting footprint, perk values, drop rates, upgrade costs,
  event rules, world affinity, or level modifiers.
- Common items should remain useful through sets, small size, and efficient
  upgrades.
- Diva items should feel prestigious but not mandatory for normal progression.
- Event advantages should help, not decide events by themselves.
- Randomness should create surprise, not distrust.
- Failure should point toward better matching, better room composition, or
  stronger collection progress, not only a purchase prompt.

## MVP Data Requirements

The MVP should include enough data to validate "decor from board becomes room
power" without building the full live catalog.

Minimum item data:

- 25 to 40 Y2K Mall decor items;
- 3 rarity tiers plus one Diva prototype;
- Plasma TV as the first Y2K Mall Diva;
- 2 named item sets;
- at least 6 functional perks;
- active/passive item classification;
- size class and room footprint for every item;
- category and world tags for every item;
- fragment and duplicate behavior;
- upgrade cost and at least one visible upgrade expression;
- swatch or variant data for a subset of items;
- drop table entries for full items, fragments, and swatches;
- economy costs using Style Stars, World Tokens, Event Currency, Fragments, and
  Gems only where appropriate;
- item card copy for rarity, perk, set, size, and source.

Minimum perk pools:

- capture;
- combo;
- special creation;
- starting board;
- event economy;
- set synergy.

Minimum systems:

- active slots starting at 2;
- separate Diva slot placeholder;
- 2/4/6+ set thresholds;
- duplicate-to-fragment conversion;
- guaranteed Diva fragment milestone path;
- random fragment drops;
- very rare full Diva drop path;
- no Coins and no Style Points.

## Open Questions

1. Should off-aesthetic affinity affect only set bonuses, only individual perks,
   or both?
2. How many random perk slots should each rarity support at launch?
3. Should random perk refinement use only Fragments and Style Stars, or also
   World Tokens?
4. What is the exact Plasma TV active effect and cooldown?
5. Do full-item drops require a win in all modes, or can some events keep them
   after a loss?
6. How transparent should item drop and reroll odds be in the MVP?
7. What is the first-pass size grid for the Y2K Mall room shell?
8. Which item categories can share placement zones?
9. Should supporter-pack decor be cosmetic-only or allowed to have low-impact
    functional perks with free alternatives?
10. How often should limited sets rerun, and how should fragments carry over?
11. When leaderboards launch, do event builds need disclosure for paid
    convenience effects?
