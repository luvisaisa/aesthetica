# AESTHETICA Game Design

## Purpose

This document turns the AESTHETICA concept into a working game design direction.
It defines the core player experience, match-3 rules, progression systems,
decor functionality, reward flow, economy assumptions, and the major decisions
that need owner input before production design hardens.

This is a living design document. It should stay practical enough to guide an
MVP and detailed enough that future system documents can split out of it.

## Design north star

AESTHETICA is a mobile collectible match-3 game where rooms are builds.

The player should always feel this chain:

1. I played a beautiful themed board.
2. I captured decor from that board.
3. I placed that decor in my room.
4. My room changed how future levels play.
5. My collection expresses my taste and gives me goals beyond level completion.

The central design challenge is making room decoration feel mechanically useful
without turning the game into a booster dependency or stat-management chore.

## Primary audience

The game targets mobile players who like:

- match-3 and puzzle progression;
- collection books and completion goals;
- interior design and room customization;
- aesthetic identity, fashion-adjacent themes, and visual curation;
- low-friction daily play;
- limited events and seasonal drops;
- optional optimization without mandatory min-maxing.

The ideal player can enjoy AESTHETICA casually as a solo decor collection game,
but also find enough buildcrafting depth to replay levels, optimize rooms, chase
rare items, and compare scores through lightweight leaderboards.

## Player fantasy

The player is a curator of aesthetic rooms. They are not just renovating a house
or buying decor from a shop. They are discovering style objects inside themed
match worlds, turning those finds into rooms, and building a personal gameplay
identity through the items they choose to display and activate.

The fantasy should avoid feeling like generic home renovation. AESTHETICA is
about taste, collections, statement pieces, and style builds.

## Core loop

### Session loop

1. Player opens the game and sees current room, active world, events, and daily
   goals.
2. Player chooses a level, replay challenge, event board, or room objective.
3. Player enters a themed match-3 board.
4. Player completes level objectives and attempts to capture decor objects.
5. Player receives Style Stars, rating stars, fragments, decor, XP, and event
   progress.
6. Player places or upgrades decor.
7. Player reviews active room powers and set progress.
8. Player starts another level with improved or altered advantages.

### Long-term loop

1. Unlock a world.
2. Learn the world tile set, blockers, objectives, and decor pool.
3. Clear level chapters and collect core decor.
4. Complete sets and raise room style score.
5. Optimize active room powers for challenges and events.
6. Chase rare, Legendary, and Diva items.
7. Participate in live events and seasonal drops.
8. Revisit older worlds with stronger rooms and new objectives.

## Game modes

### Main levels

Main levels are the primary progression path. They introduce tiles, blockers,
capture rules, room powers, and world modifiers in a controlled sequence.

Main levels should:

- be playable in short mobile sessions;
- use move limits as the default challenge model;
- award stars based on score, efficiency, captures, or objective completion;
- unlock room items, world chapters, and new system features;
- provide consistent forward progress even when rare drops do not appear.

### Replay levels

Replay levels let players revisit completed boards for collections, fragments,
event currency, and improved star ratings.

Replay levels should not feel like wasted play. They can include:

- higher drop chances for missed decor;
- alternate objective variants;
- style score bonuses;
- event overlays;
- challenge modifiers;
- collection milestone progress.

### Event levels

Event levels are time-limited boards tied to aesthetic drops, seasonal
collections, Diva chases, or special world variants.

Event levels can use:

- limited decor objects;
- event currency;
- event-only blockers;
- leaderboard scoring;
- special room-power rules;
- rerun-friendly reward tracks.

### Room challenges

Room challenges test collection and curation rather than only match skill. They
can ask players to assemble rooms around constraints, tags, rarity limits, set
bonuses, or aesthetic prompts.

Possible challenge formats:

- reach a target style score with limited item slots;
- build around a required Diva or set;
- maximize a gameplay perk category;
- decorate for a weekly aesthetic prompt;
- submit a room card for social likes or asynchronous ranking.

Room challenges should start as solo collection goals and asynchronous showcase
activities. Competitive ranking can expand later after the core collection loop
is proven.

### Challenge tower

The challenge tower is a later-game mode for optimized builds. It gives players
harder boards, escalating modifiers, and better rewards for using room powers
well.

The tower should be optional, not the baseline tuning target for casual players.

## Board design

### Board model

Default board rules:

- swap adjacent tiles to create matches of three or more;
- matches clear tiles and spawn new tiles from above or from world-specific
  spawn points;
- cascades can create combo chains;
- levels use a move limit unless a special mode defines another pressure;
- objectives determine success;
- score determines stars, leaderboard rank, or bonus rewards.

### Board sizes

First playable uses a 7x7 board for phone readability. Later content may use:

- 7x7 for introductory, capture-heavy, and highly controlled levels;
- 8x8 for denser standard chapters after readability is proven;
- 9x9 for later or event boards with more blockers and capture objects.

The MVP begins with one 7x7 default board size and only expands once tile
readability and mobile input are proven.

### Tile identity

Each world has its own tile set, but all tiles must maintain:

- distinct silhouette;
- strong color/value separation;
- readable selected and matched states;
- limited visual noise at small sizes;
- consistent material treatment within the world.

Y2K Mall starting tile candidates:

| Tile | Role |
| --- | --- |
| Flip Phone | Core collectible icon and possible capture-linked tile |
| Purple Heart Gem | High-emotion tile with strong color identity |
| Blue Star | Special-creation associated tile |
| Shopping Bag | Capture and event currency association |
| Mirror Ball | Rare tile, special tile, or Diva-linked tile |
| CD | Area or color-clear association |
| Lip Gloss | Cosmetic collectible and set component association |

### Match shapes and specials

Initial special rules should stay familiar:

| Match | Result |
| --- | --- |
| 3 in a row | Clear matched tiles |
| 4 in a row | Create line clear special |
| 5 in a row | Create color clear special |
| L or T shape | Create area burst special |
| Square 2x2 | Create capture helper special, if used |

Special names should be world-skinned while their gameplay remains consistent.

Y2K Mall special naming:

| Generic special | Y2K Mall skin | Effect |
| --- | --- | --- |
| Line clear | Glitter Star | Clears one row or column |
| Area burst | Mirror Ball Pop | Clears a small radius |
| Color clear | CD Burst | Clears one tile type |
| Capture helper | Flip Phone Ping | Targets objective or decor capture object |
| Event collector | Shopping Bag Sweep | Collects adjacent fragments or event currency |

### Special combinations

Special combinations create high-satisfaction moments and should be part of the
MVP once the base board is stable.

Examples:

- line + line: clear row and column;
- line + burst: clear three rows and three columns;
- burst + burst: larger area clear;
- color clear + tile: clear all matching tiles;
- color clear + special: convert matching tiles into specials before clearing;
- capture helper + special: special prioritizes decor objects or blockers.

## Objective design

Objectives should balance classic match-3 clarity with AESTHETICA's decor
capture identity.

### Objective families

| Family | Description | Example |
| --- | --- | --- |
| Collect tiles | Clear a required number of tile icons | Collect 20 flip phones |
| Clear blockers | Remove board obstacles | Break 12 display glass tiles |
| Capture decor | Interact with decor objects on board | Capture 3 bubble lamp fragments |
| Drop objects | Bring an item to a capture zone | Drop 2 shopping bags to checkout |
| Charge objects | Fill a meter through matches or specials | Charge the mirror ball 4 times |
| Combo/score | Hit scoring or chain requirements | Create 5 cascades |
| Event gather | Collect temporary event currency | Collect 60 VIP tokens |
| Rare spawn | Capture a rare object before it exits | Catch the Diva token |

### Objective count per level

MVP recommendation:

- early levels: 1 objective;
- standard levels: 2 objectives;
- advanced levels: 2 to 3 objectives;
- event challenge levels: 3 objectives only when readability is proven.

### Difficulty tuning levers

Difficulty can be tuned through:

- move count;
- objective quantity;
- blocker density;
- board shape;
- tile color count;
- spawn rate of capture objects;
- number of required hits;
- special tile availability;
- room-power restrictions;
- event modifiers.

Avoid tuning primarily through bad randomness. Failures should usually feel like
the player could make better decisions, use a better room build, or improve an
item collection.

## Decor capture design

Decor capture is the main differentiator. It should be introduced early and
repeated often enough that players associate matching with collecting.

### Capture object classes

| Class | Board behavior | Reward |
| --- | --- | --- |
| Full Item | Occupies a board cell or object layer | Unlocks or awards decor directly |
| Fragment | Small collectible target | Progress toward item unlock or upgrade |
| Blueprint | Rare unlock target | Enables crafting or upgrading |
| Swatch | Cosmetic variant target | Unlocks recolor or material variant |
| Diva Token | Rare prestige target | Progress toward Diva item or animation |
| Event Material | Temporary target | Event shop or milestone progress |

### Capture methods

The game can support multiple capture methods, but each level should clearly
teach which one is active.

| Method | Description | Best for |
| --- | --- | --- |
| Adjacent match | Match tiles next to object to damage or collect it | Early decor capture |
| Drop to zone | Move object to bottom or checkout lane | Shopping bags, heavier items |
| Layer clear | Remove covers before capturing hidden decor | Display cases, gift wrap |
| Special hit | Specials collect or damage object | Rare decor, harder boards |
| Charge meter | Matches nearby fill the object meter | Diva fragments, big statement items |
| Timed escape | Object exits after moves unless captured | High-tension rare spawns |

### Capture reward states

Capture outcomes should be explicit:

- **Found**: new item added to collection.
- **Duplicate**: converted into fragments or upgrade progress.
- **Variant**: new swatch or finish unlocked.
- **Upgrade ready**: enough fragments or materials to improve item.
- **Diva progress**: visible progress toward a prestige unlock.

## Room and loadout design

### Room structure

Rooms are visual spaces with gameplay slots. A player can decorate the room
freely within constraints, but only selected items should affect gameplay.

Design rule:

- room uses hybrid spatial placement, not pure grid inventory and not fully
  freeform editing;
- room contains many visible decor placements with practical size constraints;
- large decor consumes larger anchor spaces;
- multiple smaller decor pieces can fit together on shelves, surfaces, walls,
  floors, and display zones;
- placement should feel like arranging a real room, simplified for mobile
  readability and production control;
- player chooses a smaller set of active power slots;
- aesthetic and set bonuses reward placing multiple matching items from the
  same world or collection;
- room style score reflects broader collection and placement;
- gameplay power stays readable through a compact loadout summary.

### Worlds and room identity

Each world owns its own aesthetic identity, furniture catalog, and themed room
or showcase space. AESTHETICA does not need a generic global home as a primary
design surface. The player progresses through style worlds, collects decor from
those worlds, and benefits from placing multiple items from the same aesthetic
set.

World furniture is dedicated to its aesthetic first. Cross-world mixing can
exist later as a special showcase or advanced personalization feature, but the
core design should make each world feel coherent and collectible on its own.

### Slot categories

Suggested room categories:

| Slot | Examples | Gameplay theme |
| --- | --- | --- |
| Lighting | lamps, neon signs, candles | special creation, charge effects |
| Seating | chairs, couches, thrones | move economy, comeback bonuses |
| Surface | tables, shelves, vanities | capture, fragment, or storage bonuses |
| Wall | posters, mirrors, frames | objective, score, or reveal bonuses |
| Floor | rugs, tiles, mats | board-start or blocker bonuses |
| Plant/Pet/Ambient | plants, plush, companion objects | event and world affinity bonuses |
| Tech | TVs, computers, phones | targeting, specials, rerolls |
| Statement | large rare items, Diva pieces | signature powers and prestige |

### Spatial placement rules

Room placement should feel like light spatial inventory management. The player
is deciding how to fit favorite pieces into a stylish room, but they are not
manually dragging every object at arbitrary pixel positions.

Recommended placement model:

- each room has authored placement zones;
- each zone supports compatible item categories and size classes;
- item sizes can include tiny, small, medium, large, and statement;
- some zones can hold several tiny or small items;
- larger pieces reserve the full zone or block nearby subslots;
- surfaces can hold layered arrangements such as decor trays, phones, CDs,
  lamps, plush, and collectibles;
- wall zones can hold posters, mirrors, shelves, signs, or grouped mini decor;
- floor zones can hold rugs, tables, plants, seating, and large statement
  pieces;
- the UI should preview fit, conflicts, and set/aesthetic bonuses before
  placement is confirmed.

The goal is strategic room composition, not a sandbox editor.

### Active power model

Active item slots should start small and expand as the player learns the decor
system. Because AESTHETICA will have many items, rarities, upgrades, and
weighted randomized perks, slot count should not be the only balancing lever.

Design rule:

- 2 active item powers at onboarding;
- 3 to 4 active item powers during early Y2K Mall progression;
- 5 to 6 active item powers during midgame world progression;
- 7 to 8 active item powers for late-game optimized builds;
- 1 active Diva slot;
- passive style score and set bonuses handled separately.

Recommendation: cap the late game at 8 normal active item powers plus 1 Diva
slot unless testing proves the UI and balance can support more. Eight is enough
to make large collections matter while still letting the player understand their
build at a glance.

To keep high-rarity and randomized perks from overwhelming balance, active
loadouts should use room space as the primary limiter:

- stronger items are usually physically bigger;
- bigger items consume larger zones, full anchor spaces, or multiple subslots;
- powerful statement and Diva pieces can block nearby placement opportunities;
- smaller items are easier to fit together but usually have narrower effects;
- world affinity scaling, where off-aesthetic perks are less effective in some
  worlds;
- event-specific loadout rules for special challenges.

Stacking similar bonuses is part of the fun of creating strategic builds. The
game should allow players to pursue focused builds, then rebalance specific
items, room footprints, world modifiers, or event rules as needed.

### Active loadout balance

The primary active-loadout balance model is spatial. A player can stack similar
bonuses if they can fit the required items into the room and active loadout.
This makes the room itself part of the strategy instead of adding abstract
capacity math.

Powerful item balance levers:

- physical size;
- compatible placement zones;
- blocked neighboring subslots;
- active slot requirement;
- world affinity;
- set membership;
- upgrade cost;
- drop rate;
- event-specific tuning.

Recommendation for AESTHETICA:

- do not use visible rarity budget at launch;
- do not hard-cap stacked bonus categories by default;
- let stacking be a strategic build fantasy;
- make high-impact items larger or more spatially demanding;
- keep an internal hidden power score for balancing and analytics;
- rebalance by adjusting item footprints, perk values, drop rates, level
  modifiers, or event rules as needed.

This keeps the early fantasy focused on decorating and collecting instead of
capacity math, while still giving design enough levers to control runaway
builds.

### Power application timing

Room powers can apply at different points:

| Timing | Example |
| --- | --- |
| Start of level | Begin with one special tile |
| During matching | Cascades score 5% more |
| During capture | First decor object needs one fewer hit |
| On objective progress | First blocker clear counts double |
| On failure protection | Add one move if final objective is nearly complete |
| Event-only | Gain extra event currency |
| End of level | Bonus fragment chance after win |

### Build recommendations

The game should eventually provide simple build suggestions:

- Capture Build;
- Combo Build;
- Event Currency Build;
- Special Tile Build;
- Objective Build;
- Diva Showcase Build.

These suggestions can reduce system friction and help casual players benefit
from functional decor without studying every item.

## Item design

### Item data fields

Every decor item should eventually define:

- item ID;
- display name;
- world;
- aesthetic tags;
- category;
- rarity;
- placement slot;
- visual asset references;
- unlock source;
- duplicate behavior;
- upgrade path;
- active/passive classification;
- perk effect;
- perk trigger;
- perk scaling;
- set membership;
- variant list;
- event eligibility;
- collection book entry;
- monetization eligibility;
- accessibility/readability notes.

### Rarity ladder

| Rarity | Intended role | Perk shape |
| --- | --- | --- |
| Common | Basic collection, room filling, intro sets | Small, simple passives |
| Uncommon | Early specialization | Slightly stronger or conditional passives |
| Rare | Build direction | Clear objective or capture utility |
| Epic | Set anchor | Distinct perks with visible impact |
| Legendary | Major chase | Strong effects, animation, prestige |
| Diva | Top-tier collectible | Signature behavior, bespoke animation, social status |

### Weighted randomized perks

Items can support weighted randomized perks to make duplicate items, rarity, and
upgrades more interesting. Randomized perks should create build variety, not
opaque gambling pressure.

Recommended rules:

- each item has a fixed identity perk or category so it still feels authored;
- randomized perks roll from a controlled pool based on item category, world,
  rarity, and upgrade state;
- higher rarity increases access to stronger or more unusual perk weights;
- reroll or refinement systems should be limited and transparent;
- duplicate items can improve the item, unlock variants, or allow perk
  refinement;
- no randomized perk should be required to complete normal progression;
- item cards should clearly show base perk, rolled perk, rarity, upgrade level,
  set tags, and active-slot cost if that system is added.

### Upgrade design

Upgrades should enhance both visual and functional value.

Possible upgrade steps:

1. unlock item;
2. improve perk value;
3. unlock variant or detail;
4. unlock room animation;
5. unlock set synergy;
6. unlock profile/showcase flair.

Avoid pure percentage ladders as the only upgrade expression. Visible changes
matter because this is a decorating game.

## Set design

Sets reward themed collection and style cohesion.

### Set activation

Set bonuses are based on placed items from the same aesthetic world, collection,
or named set. They should reward curating a coherent room without requiring the
player to activate every item individually.

Starting rule:

- 2 matching placed items unlock a small set or aesthetic bonus;
- 4 matching placed items unlock a stronger bonus and visible room detail;
- 6 or more matching placed items unlock the set's main identity bonus;
- named sets can use their own 2-piece, 4-piece, and 6-piece thresholds;
- Diva set bonuses require the Diva item to be placed, and the strongest Diva
  gameplay effect requires the Diva item to occupy the active Diva slot;
- active power slots still determine which individual item perks are equipped.

This lets players benefit from matching multiple pieces from one aesthetic world
while keeping individual room powers readable.

Players should need at least 2 items from a single aesthetic in a room to unlock
that aesthetic's first meaningful bonus. Cross-aesthetic rooms are allowed and
should not be directly punished, but focused aesthetic stacking should be more
efficient for set bonuses and world-specific perks.

Some levels in different aesthetic worlds can reduce the strength of
aesthetic-specific perks that do not belong to the current world. This should be
communicated as world affinity, not punishment. Generic perks, active item perks,
and non-world-specific bonuses should keep most of their value so players do not
feel that mixed rooms are invalid.

### Set bonus scale

Set bonuses should be exciting but capped:

- 2-piece bonus: minor utility;
- 4-piece bonus: stronger identity and visible room effect;
- 6-piece or complete bonus: main gameplay perk plus prestige treatment;
- Diva-complete bonus: prestige animation and signature effect.

## Progression design

### Account progression

Account progression represents overall player growth:

- player level from completed levels and events;
- feature unlocks;
- profile cosmetics;
- room slots;
- world unlocks;
- daily quest expansion;
- event eligibility.

### Active slot unlock pacing

Active item slots unlock across the first eight worlds. The first content arc
should teach and expand the loadout gradually, then later content can add new
systems, slot variants, or specialized challenge rules.

Initial pacing target:

| World | Active item slots | Notes |
| --- | ---: | --- |
| 1. Y2K Mall | 2 to 3 | Teaches first room powers and the Plasma TV Diva chase |
| 2. Kawaii Cafe | 4 | Supports early set and perk synergy |
| 3. Botanical Loft | 5 | Opens stronger specialization |
| 4. Midnight Edge | 6 | Midgame buildcrafting baseline |
| 5. Soft Minimal | 7 | More room for upgraded and rarer items |
| 6. Cyber Studio | 7 | Keeps build depth while adding tech-oriented effects |
| 7. Cat Condo | 8 | Full first-arc loadout begins |
| 8. Maximalist Dreamhouse | 8 | Full first-arc loadout with high-density collection fantasy |

The active Diva slot should unlock separately after the player understands
normal active powers and has seen Diva progress. A good target is late World 1
or early World 2 if the Plasma TV Diva chase is introduced in Y2K Mall.

### First eight worlds

| # | World | Refined concept | Visual identity |
| ---: | --- | --- | --- |
| 1 | Y2K Mall | Flagship world with glossy mall culture, flip phones, lip gloss, food court, arcade, and fashion boutiques | Pink chrome, lavender glass, pearlescent whites, cyan glow |
| 2 | Kawaii Cafe | Cute, sweet, plushy, collectible cafe fantasy | Pastel desserts, bear chairs, bunny mugs, strawberry milk, rounded UI |
| 3 | Botanical Loft | Plants, sunlight, cozy apartment, wellness-core | Greenery, terracotta, cream, rattan, hanging plants, soft gold |
| 4 | Midnight Edge | Edgy dark glam, alt fashion, moody bedroom or underground lounge | Black, burgundy, chrome, vinyl, chains, neon red/purple |
| 5 | Soft Minimal | Calm, elegant, clean girl / gallery apartment energy | Warm whites, beige, stone, glass, subtle blush, sparse luxury |
| 6 | Cyber Studio | Cute-premium computer and tech world | Transparent monitors, keyboards, holograms, pixel charms, cyan/purple LEDs |
| 7 | Cat Condo | Cozy luxury pet apartment / cat cafe / collectible cat fantasy | Cat trees, velvet cushions, fish bowls, paw icons, sunbeams |
| 8 | Maximalist Dreamhouse | Curated clutter, eclectic collector-core, colorful home fantasy | Pattern mixing, gallery walls, funky furniture, saturated jewel tones |

### Chapter and world progression

AESTHETICA uses 12-level aesthetic chapters. The first chapter is Y2K Mall Floor
1. Completing a chapter unlocks the next chapter in that same aesthetic and, at
selected milestones, lets the player choose one new aesthetic Chapter 1 from
three offered locked worlds.

This creates semi-linear progression: players always have a clear forward path,
but they do not have to stay in one aesthetic for a long run. Difficulty scales
by chapter number and by world unlock order. Earlier unlocked aesthetics are
gentler entry points; later unlocks remain introductory for their own aesthetic
but start slightly more demanding.

Example: completing Y2K Mall Floor 1 can unlock Y2K Mall Floor 2 and offer a
choice such as Plant Greenhouse 1, Dreamy Bedroom 1, or Kawaii Kitchen 1.

World progression represents mastery of one aesthetic:

- chapter completion;
- chosen world unlock order;
- world room upgrades;
- world decor collection;
- world set completion;
- world Diva progress;
- challenge unlocks;
- prestige/replay track.

### Room progression

Room progression represents curation:

- style score;
- placed item count;
- set completion;
- active slot unlocks;
- room shell upgrades;
- background and lighting variants;
- showcase status.

For MVP, style score should be calculated from item/set data only: ownership,
rarity, upgrades, placed item count, Diva status, room upgrades, and
set/color/aesthetic thresholds. Placement quality should be deferred until the
room editor can explain fit and curation bonuses clearly.

### Item progression

Item progression represents collection depth:

- unlock;
- duplicate fragments;
- upgrade levels;
- swatches;
- animation upgrades;
- set synergy;
- prestige border or profile use.

## Rewards

### Level reward bundle

A standard win can award:

- account XP;
- Style Stars;
- world tokens;
- item fragments or captured decor;
- random bonus drop;
- event currency if event is active;
- star rating;
- collection progress.

### Diva acquisition

Diva items should have multiple acquisition paths so they feel rare without
being purely random.

Design rule:

- specific milestone levels award a guaranteed Diva fragment on first clear;
- Diva fragments can also drop randomly from eligible levels;
- any level can have a very rare chance to drop a full Diva item directly;
- event and world content can increase the chance of relevant Diva fragments;
- duplicate Diva items convert into high-value fragments, animation progress,
  prestige variants, or upgrade materials.

The guaranteed milestone fragment path gives players visible long-term progress.
The random fragment path makes normal play exciting. The very rare full-item
drop creates the high-emotion collectible moment without being the only route to
ownership.

### First Y2K Mall Diva

The first Y2K Mall Diva item is **Plasma TV**.

Design direction:

- animated screen glow and ambient room light;
- prestige profile/showcase treatment;
- strong but controlled starting-board perk;
- Y2K Mall fragment milestones;
- very rare full-item drop chance from any level;
- extra fragment opportunities from Y2K Mall events.

### Loss rewards

Losses should not feel like total waste, especially if the player captured
something before failing.

Possible loss rewards:

- partial fragments captured before failure;
- reduced XP;
- quest progress for non-win tasks;
- small style star consolation;
- optional continue prompt.

Captured full decor is not kept if the player loses or abandons the level.
Fragments, event currency, and low-stakes progress may still be partially kept
depending on the mode, but full item unlocks require a win.

### Rating stars

Rating stars are the 1-3 level completion rating. They are separate from Style
Stars, which are the score-derived main currency.

Rating stars can be based on:

- score threshold;
- moves remaining;
- combo performance;
- decor capture completion;
- objective efficiency.

Initial recommendation: use score thresholds influenced by moves remaining and
combos, while keeping objective completion as the win condition.

### Style Stars

Style Stars are the player's score from playing levels and the main earned
currency. They replace separate Coins or Style Points currencies.

Design rule:

- every level produces a score;
- the score converts into Style Stars when the level resolves;
- better matching, stronger combos, remaining moves, room perks, and objective
  efficiency can increase Style Stars;
- Style Stars are used for routine upgrades, low-tier shop items, basic room
  improvements, and common crafting costs;
- score leaderboards use the same underlying performance score, while spendable
  Style Stars are the currency version of that result.

This keeps the economy tied directly to match performance: playing well earns
more of the main currency.

## Economy design

### Currency roles

| Currency | Earned from | Used for |
| --- | --- | --- |
| Style Stars | Level score, ads, quests, daily gifts | Basic upgrades, low-tier shop items, routine costs |
| World Tokens | World levels, world quests | World item upgrades and unlocks |
| Gems | Premium purchase, limited free grants | Premium decor, cosmetics, energy, event items |
| Event Currency | Event levels and quests | Event shop and limited milestones |
| Fragments | Captures, duplicates, rewards | Item unlocks and upgrades |
| Hearts/Energy | Time recovery, rewards, optional purchase | Failed or abandoned level attempts |

### Economy stance

The economy should support collection, not punish play.

Current recommendation:

- use Style Stars as the main soft currency;
- include gems as premium currency;
- include fragments for item progress;
- include world tokens to keep world collections coherent;
- use hearts/energy only when the player fails or abandons a normal level;
- successful level attempts should not consume hearts/energy;
- avoid charging hearts/energy for low-stakes room, collection, or planning
  activity;
- avoid a large currency stack in MVP.

This creates pacing pressure around repeated failures without punishing normal
successful play.

## Monetization design

Monetization should feel optional, aesthetic, and supportive. Players should
spend because they want their world to look better, support development, or save
some time, not because the game blocks them.

### Acceptable monetization

- cosmetic variants;
- room skins;
- premium seasonal pass cosmetics;
- supporter packs;
- animation upgrades;
- profile/showcase cosmetics;
- convenience bundles;
- event attempts or refreshes;
- optional rewarded ads;
- premium room decor;
- tile skins;
- board frames;
- avatar items;
- energy refills;
- limited aesthetic drops;
- event items.

### Premium currency

Gems are the paid currency. Players can buy gems directly and earn small amounts
through gameplay.

Gem uses:

- premium room decor;
- tile skins;
- board frames;
- avatar items;
- energy refills;
- limited aesthetic drops;
- event items;
- shop refreshes;
- convenience purchases.

Gem purchase examples:

- Small Gem Pack;
- Medium Gem Pack;
- Large Gem Pack;
- Starter Gem Pack;
- Limited Event Gem Pack.

### Support packs

Support packs are permanent one-time purchases for players who want to support
development. They are not subscriptions. They include bonus gems plus exclusive
cosmetic rewards.

Example support packs:

| Pack | Price | Contents |
| --- | --- | --- |
| Supporter Pack | $2.99 | Small gems bonus, supporter badge, exclusive decor item |
| Founder Pack | $9.99 | Medium gems bonus, founder badge, exclusive room item, exclusive board frame |
| Dev Angel Pack | $24.99 | Large gems bonus, animated decor item, premium profile frame, optional name in supporter credits |

Support pack cosmetics should be prestige and expression items, not mandatory
gameplay advantages.

Monthly rotating aesthetic bundles can be made more permanent through purchase,
but the items should still require time, skill, or gameplay to fully unlock,
upgrade, or activate. Paid purchases can reduce FOMO and remove friction; they
should not replace the core collection loop.

### Rewarded ads

Rewarded ads are optional. Ads are never forced during gameplay, and players
only see ads when they choose to claim an extra reward.

Ad placements should appear in low-pressure moments, not inside the match board.

Allowed rewarded ad placements:

| Placement | Reward |
| --- | --- |
| After completing a level | Double Style Stars or a similar low-stakes reward |
| After failing a level | +3 extra moves |
| Daily rewards screen | Bonus gift |
| Shop screen | Refresh daily items |
| Room upgrade screen | Reduce upgrade time |
| Energy screen | Restore a small amount of energy |
| Event screen | Bonus event tokens |

### Guardrails

- no hard paywall for core progression;
- no paid-only dominant gameplay power;
- no opaque collection odds;
- clear rerun policy for limited items;
- free paths for meaningful event rewards;
- leaderboards should account for power differences if paid convenience affects
  event performance;
- no forced ads;
- no aggressive popups;
- no pay-to-win;
- paid purchases can remove ads or make rotating aesthetic bundles easier to
  access permanently, but should still require play to fully realize their value.

Because the product should lean solo collection first, monetization should favor
collection expression, room personalization, season support, and convenience.
Competitive monetization pressure should remain low during the early product
phase.

## Live design

The first live direction should be solo-collection-led. Players can compare
scores, room progress, and collection status, but competitive systems should
support the core aesthetic chase rather than dominate it.

### Daily structure

Daily play should offer:

- daily quests;
- login reward or boutique refresh;
- recommended replay target;
- event task if active;
- room or collection reminder.

### Weekly structure

Weekly play can offer:

- room challenge;
- replay rush;
- event leaderboard;
- collection milestone;
- shop/theme refresh.

### Leaderboards

Leaderboards should exist, but they should start lightweight and separated by
what they measure. The recommended starting model is three leaderboards rather
than one weighted all-in leaderboard.

- **Score Leaderboard:** per-level and per-world performance based on match
  score, efficiency, and clear quality.
- **Style Leaderboard:** room or world style score based on collection,
  placement, rarity, set completion, and showcase quality.
- **Event Leaderboard:** event progress, event currency, challenge clears, or
  event-specific score.
- room/style showcase ranking only if the scoring is understandable;
- friend and cohort views before hard global competition.

Avoid one weighted leaderboard at launch. A combined ranking is harder to
explain, easier to distrust, and more likely to collapse different player
motivations into one opaque number. A combined prestige score can exist later as
a profile badge, but the competitive surfaces should stay separate.

Paid/non-paid brackets are probably unnecessary at launch if paid products
mostly remove ads, reduce FOMO, or preserve access to rotating aesthetic
bundles. If future paid convenience materially affects score, event progress, or
style ranking, the game should add filters, disclosure, or separate cohorts.

The long-term design can become more competitive once the audience, economy,
and balance model are established.

### Seasonal structure

Seasons can deliver:

- new aesthetic drop;
- limited decor set;
- premium and free reward track;
- Diva spotlight;
- room challenge prompts;
- collection reruns.

## Onboarding

The first-time user experience should prove AESTHETICA quickly.

Recommended onboarding sequence:

1. Show Y2K Mall fantasy and first room.
2. Teach basic match-3.
3. Teach first special tile.
4. Introduce a visible decor fragment on board.
5. Capture the decor and win the level.
6. Place the decor in the room.
7. Show its small room power.
8. Enter the next level with that power active.
9. Unlock collection book after a few items.
10. Introduce sets and rarity after the player understands placement.

The key is that the player should experience "decor from board becomes power in
room" within the first few minutes.

## MVP design target

The MVP should validate the unique loop through a real match-3 implementation,
not only a static mock or clickable prototype. The first build should focus on
getting the Y2K Mall code, mechanics, data shapes, and content pipeline clean
enough to reuse for future worlds.

### Required systems

- swap-based match-3 board;
- move-limited levels;
- at least 5 tile types;
- at least 3 special types;
- at least 3 objective families;
- decor capture objects;
- basic reward screen;
- Y2K room placement;
- active room powers;
- item collection;
- item rarity;
- one set bonus;
- one Diva-style prototype item;
- simple profile or collection progress.

### Technical direction

The first playable should be production-minded even if content is limited:

- world data should be configurable, not hardcoded only for Y2K Mall;
- tile definitions, blocker definitions, objective definitions, item data,
  room zones, set thresholds, and drop tables should use reusable data shapes;
- Y2K Mall should be the only implemented world at first, but the code should
  expect future worlds with different tiles, blockers, rooms, and events;
- core match-3 logic should be cleanly separated from world presentation and
  content data;
- room/loadout effects should apply through a clear effect pipeline rather than
  one-off level scripts;
- the MVP can fake backend/live services locally, but save data and content
  schemas should be designed with persistence in mind.

### MVP content

- 12-level aesthetic chapters, starting with Y2K Mall Floor 1;
- first chapter-map expansion that includes Y2K Mall Floor 2 and one chosen new
  aesthetic Chapter 1 path;
- 25 to 40 decor items;
- 2 item sets;
- 1 room shell;
- 1 event prototype;
- 1 Diva prototype;
- 1 to 2 replay challenge formats.

### MVP success criteria

The MVP is successful if players:

- understand the decor capture loop without explanation outside the game;
- want to place captured items immediately;
- notice room powers affecting later boards;
- replay levels for decor, not only stars;
- understand rarity and set progress;
- can enjoy the game without paid boosters;
- ask what the next aesthetic world is.

## Balance principles

- Decor perks should change decisions, not guarantee wins.
- Common items should remain useful in sets or early builds.
- Diva items should be prestigious but not mandatory for normal progression.
- Event advantages should help, not make events pay-to-win.
- Powerful items should usually take up more room space, making spatial
  composition a balance system.
- Stacked bonuses are allowed and should support strategic build identity, with
  rebalancing handled case by case.
- Replay rewards should respect player time.
- Failure should point to a better strategy, stronger room, or better matching,
  not only a purchase prompt.
- Randomness should create surprise, not distrust.
- Solo collection is the main product center; leaderboards add replay value but
  should not dictate the baseline experience.

## Decisions needed

These questions still need owner direction before the design becomes a
production spec:

1. Should leaderboard entries eventually have paid/non-paid cohorts if paid
   convenience starts affecting performance?
2. Once the first-eight-world item catalogs are designed, should off-aesthetic
   world affinity nerfs affect only set bonuses, only individual perks, or both?

## Related documents

- `AESTHETICA-CONCEPT-PLAN.md`: high-level product concept and world direction.
- `WORLD-Y2K-MALL.md`: planned first-world design bible.
- `DECOR-SYSTEM.md`: planned item, rarity, perk, and set specification.
- `ROOM-SYSTEM.md`: planned room placement and loadout specification.
- Future live-ops documentation: planned event, season, and monetization
  specification after first playable scope is proven.
- `MVP-SCOPE.md`: planned prototype and milestone scope.
