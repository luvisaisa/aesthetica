# AESTHETICA World Bible: Y2K Mall

## Purpose

Y2K Mall is the first core world for AESTHETICA. It must prove the full promise
of the game: themed match-3 boards, decor captured from play, hybrid room
placement, spatial buildcrafting, aesthetic set bonuses, Style Stars as score
currency, and a first Diva chase.

This document is the first-world guideline for content, UI, board mechanics,
decor, room design, and event concepts. It depends on:

- `GAME-DESIGN.md` for core loops, economy, and progression.
- `DECOR-SYSTEM.md` for item schema, rarity, perks, drops, upgrades, and
  spatial item balance.
- `ROOM-SYSTEM.md` for room placement, active loadouts, set thresholds, style
  score, and social showcases.

## World Summary

**World name:** Y2K Mall  
**Role:** World 1, onboarding world, first room, first decor collection, first
Diva chase  
**Progression structure:** 12-level mall-floor chapters inside the broader semi-linear aesthetic chapter map  
**Fantasy:** luxury mall nostalgia, glossy electronics, boutique shopping,
pastel glass, chrome, lilac lighting, pink tech, CDs, flip phones, neon hearts,
sparkly atriums, soft TV glow  
**First Diva:** Plasma TV  
**Primary room:** Y2K lounge / mall boutique hangout  
**Primary build themes:** special tile creation, capture support, event
currency, combo sparkle, starting-board advantages  
**Primary emotion:** "I found this cute object on the board, now it makes my
room prettier and my next level stronger."

## Design Goals

- Teach match-3 basics without hiding the decor fantasy.
- Show decor capture within the first few minutes.
- Make the first room feel valuable immediately.
- Use glossy Y2K visuals while keeping board tiles readable.
- Introduce spatial item balance through obvious item sizes.
- Establish Style Stars as score-derived main currency.
- Introduce 2/4/6+ set and aesthetic thresholds.
- Seed the Plasma TV Diva chase early without making it mandatory.
- Leave room for replay, events, and future aesthetic worlds.

## Visual Identity

Y2K Mall should look premium, toy-like, and nostalgic without becoming noisy.

### Palette

Primary colors:

- bubblegum pink;
- lilac;
- soft purple;
- aqua blue;
- chrome silver;
- glass white;
- neon magenta.

Accent colors:

- hot pink;
- holographic cyan;
- lavender shadow;
- pearl highlight;
- glossy black for tech screens;
- pale mall-atrium gold used sparingly.

### Materials

- translucent glass;
- glossy plastic;
- chrome;
- holographic foil;
- soft neon tubing;
- mirror ball reflections;
- plush and velour accents;
- pearly gradients used on objects, not as the whole UI theme.

### Visual Rules

- Board tiles need strong silhouettes before material detail.
- Chrome and glass should not reduce tile contrast.
- Sparkles should celebrate matches and captures, not obscure board state.
- UI panels can use glassmorphism, but text and objective icons must remain
  high contrast.
- The room should feel dense and collectible, while the board should stay clean
  enough for fast matching.

## Audio Direction

Audio should feel like a polished boutique arcade inside a mall.

Suggested palette:

- soft pop stingers;
- glass chimes;
- camera-flash sparkles;
- CD skip accents;
- phone chirps;
- gentle bass pulses for specials;
- mall ambience during room view;
- warm TV hum for Plasma TV.

Capture and rare-drop sounds should be distinct from normal match sounds.

## Board Tile Set

The initial tile set should use 6 to 7 core icons. Start with 6 if readability
is at risk.

| Tile | Color/readability role | Gameplay association |
| --- | --- | --- |
| Flip Phone | Pink vertical silhouette | Capture helper, targeting, rare spawns |
| Purple Heart Gem | Purple rounded silhouette | Combo, comfort, room style |
| Blue Star | Aqua angular silhouette | Special creation, Style Stars |
| Shopping Bag | Pink blocky silhouette | Capture, event currency, drops |
| Mirror Ball | Chrome circular silhouette | Burst, Diva progress, rare tile |
| CD | Silver disc with rainbow accent | Color clear, area clear, collection |
| Lip Gloss | Slim magenta accent tile | Sets, swatches, boutique goals |

### Tile Readability Requirements

- Each tile must be recognizable in grayscale shape.
- Tile animation should not change the silhouette during idle.
- Selected state should use a clean outline or glow.
- Objective tray icons must match board icons exactly.
- Tiles should not rely only on hue, because the palette is close and glossy.

## Special Tiles

Y2K Mall skins familiar match-3 specials with world-specific objects.

| Generic special | Y2K Mall special | Creation | Effect |
| --- | --- | --- | --- |
| Line clear | Glitter Star | 4 in a row | Clears row or column |
| Area burst | Mirror Ball Pop | L or T match | Clears nearby area |
| Color clear | CD Burst | 5 in a row | Clears all tiles of one type |
| Capture helper | Flip Phone Ping | 2x2 or event rule | Targets a decor object or objective |
| Event collector | Shopping Bag Sweep | Event levels or item perk | Collects adjacent fragments or event tokens |

### Special Combination Rules

Use the core combination rules from `GAME-DESIGN.md`:

- line + line clears row and column;
- line + burst clears larger cross bands;
- burst + burst clears larger area;
- color clear + tile clears that tile type;
- color clear + special creates multiple specials;
- capture helper + special prioritizes decor or blockers.

## Blockers And Board Elements

Blockers should feel like mall objects, not generic obstacles.

| Blocker | Behavior | Visual |
| --- | --- | --- |
| Display Glass | Requires adjacent matches or specials to crack and clear | Glossy case over tile |
| Gift Wrap | Layered blocker that unwraps over hits | Pink wrap and ribbon |
| Security Tag | Locks a tile until hit by match or special | Chrome tag with pink light |
| Sticker Layer | Sticky overlay cleared by adjacent matches | Cute sticker sheet |
| Boutique Lock | Blocks a decor object until key tiles are collected | Small heart lock |
| Escalator Belt | Moves objects one cell per turn in defined lanes | Pastel moving belt |
| Checkout Zone | Capture zone for dropped shopping bags or decor | Register pad at board edge |

### MVP Blocker Priority

MVP should include:

1. Display Glass.
2. Gift Wrap.
3. Security Tag.
4. Checkout Zone.

Escalator Belt and Boutique Lock can wait until later Y2K chapters or events.

## Objective Families

Y2K Mall levels should introduce objectives in this order:

| Objective | Example |
| --- | --- |
| Collect tiles | Collect 20 flip phones |
| Clear blockers | Break 12 display glass tiles |
| Capture fragments | Capture 3 Bubble Lamp fragments |
| Drop objects | Drop 2 shopping bags to checkout |
| Charge object | Charge the Mirror Ball 4 times |
| Rare spawn | Catch a Plasma TV Diva fragment before it exits |
| Event gather | Collect 60 VIP tokens |

Normal levels should usually use 1 to 2 objectives. Event or challenge levels
can use 3 after the board language is established.

## Decor Capture Rules

Y2K Mall should use clear, physical capture methods:

- match next to display objects to damage them;
- break Display Glass to reveal fragments;
- drop Shopping Bags or boxed decor to Checkout Zones;
- hit rare fragments with specials before they disappear;
- charge high-value objects through nearby matches or Mirror Ball Pops.

### Capture Feedback

Each capture should show:

- object wiggle or crack state;
- progress pip for multi-hit captures;
- clear reward icon when collected;
- short item-card reveal for new decor;
- fragment meter update for partial progress;
- room destination hint when an item can be placed.

## Room: Y2K Lounge

The Y2K Mall room is a lounge / boutique hangout inside or above the mall.
It should look like a place the player wants to keep filling with finds.

### Room Fantasy

Core elements:

- purple sofa;
- glass coffee table;
- Plasma TV / CRT-inspired screen area;
- bubble lamps;
- palm plant;
- heart neon sign;
- boutique shelving;
- CD stacks;
- flip phones;
- shopping bags;
- posters;
- chrome display stands;
- soft rug;
- neon and glass reflections.

### Room Zones

| Zone | Example placements | Notes |
| --- | --- | --- |
| Sofa zone | sofa, pillows, plush | Seating and comfort perks |
| TV wall | Plasma TV, posters, shelves | First Diva focal point |
| Coffee table | CDs, phones, lip gloss, small lamps | Dense tiny/small decor |
| Floor center | rug, table, gift box, display stand | Medium/large anchors |
| Left lighting | bubble lamp, neon tube | Special creation perks |
| Right plant/display | palm tree, boutique stand | Event and world affinity |
| Wall decor | posters, mirrors, neon signs | Score/objective bonuses |
| Shelf display | collectibles, bags, charms | Set completion and fragments |

### Spatial Balance Examples

- Plasma TV is large/statement and consumes the main TV wall anchor.
- Purple Sofa is large and consumes the seating anchor.
- Bubble Lamps are medium and can fit side lighting zones.
- CDs, flip phones, lip gloss, and charms are tiny/small and can stack on
  shelves and the coffee table.
- Mirror Ball can be statement-size if used as a room centerpiece in later
  content, but Plasma TV owns the first Diva role.

## Active Slot Progression In Y2K Mall

Y2K Mall teaches active room powers.

Suggested pacing:

| Progress | Active slots | Teaching purpose |
| --- | ---: | --- |
| Level 1-3 | 0 | Teach board basics |
| Level 5 | 1 scripted/tutorial | First capture, placement, and active slot unlock |
| Level 6-10 | 2 by Level 7 | Normal early loadout after powered return |
| Level 11-25 | 3 | First real build choice |
| Late World 1 / early World 2 | Diva slot unlock | Plasma TV chase becomes meaningful |

The permanent first-world target is 3 normal active slots by the end of Y2K
Mall progression.

## Y2K Decor Catalog

MVP target: 25 to 40 decor items.

### Starter Decor Table

| Item | Category | Size | Rarity | Role |
| --- | --- | --- | --- | --- |
| Bubble Lamp | Lighting | Medium | Rare | Star special creation |
| Plasma TV | Diva/Tech | Statement | Diva | Starting-board signature power |
| Purple Sofa | Seating | Large | Epic | Combo chain scoring |
| Glass Coffee Table | Surface | Medium | Rare | Adjacent capture support |
| Palm Tree | Plant/Ambient | Large | Rare | Event currency and world affinity |
| Heart Neon Sign | Wall/Lighting | Medium | Rare | Objective rescue or score |
| CD Stack | Collectible | Tiny | Common | CD tile and set glue |
| Flip Phone Display | Tech/Collectible | Small | Uncommon | Rare-spawn or targeting support |
| Designer Shopping Bags | Collectible | Small | Uncommon | Fragment and bag-object support |
| Lip Gloss Tray | Surface/Collectible | Tiny | Common | Swatches and boutique set |
| Chrome Floor Lamp | Lighting | Medium | Uncommon | Charge and special support |
| Y2K Poster Set | Wall | Small | Common | Style score and set filler |
| Velvet Rope | Statement | Medium | Epic | VIP/event set anchor |
| Mall Fountain Mini | Ambient | Large | Legendary | Cascade or refresh effect |
| Glitter Rug | Floor | Medium | Uncommon | Starting board or blocker help |
| Heart Pillow | Seating/Collectible | Tiny | Common | Comfort/color threshold |
| Boutique Shelf | Surface | Large | Rare | Extra tiny decor subslots |
| Charm Bracelet Stand | Collectible | Small | Uncommon | Collection and fragment perks |
| Holographic Mirror | Wall | Medium | Epic | Reveal/targeting utility |
| Gift Box Stack | Floor/Collectible | Small | Common | Event and reward theming |

### Catalog Rules

- Every item needs category, size, rarity, world tag, set tags, source, and
  active/passive status.
- High-impact items should generally be medium, large, statement, or Diva.
- Small/tiny items should matter through set thresholds, color tags, and
  efficient placement.
- Plasma TV should be the first Diva and should not be replaced by Mirror Ball
  in World 1 MVP.

## Y2K Sets

Y2K sets use 2/4/6+ thresholds.

### Bubblegum Lounge

Fantasy: cozy pink-purple hangout.

Items:

- Purple Sofa;
- Bubble Lamp;
- Heart Pillow;
- Glitter Rug;
- Heart Neon Sign;
- Glass Coffee Table.

Bonuses:

- 2 items: small special-creation or comfort bonus;
- 4 items: visible pink glow and improved combo value;
- 6 items: star specials charge faster in Y2K Mall levels.

### Mall Rat Royalty

Fantasy: shopping, phones, CDs, charms, lip gloss.

Items:

- Flip Phone Display;
- Designer Shopping Bags;
- CD Stack;
- Lip Gloss Tray;
- Charm Bracelet Stand;
- Y2K Poster Set.

Bonuses:

- 2 items: small fragment chance bonus;
- 4 items: shopping bag objectives become easier;
- 6 items: captured decor fragments can duplicate at low chance.

### VIP After Hours

Fantasy: after-dark mall lounge with velvet rope, TV glow, palms, and chrome.

Items:

- Plasma TV;
- Velvet Rope;
- Palm Tree;
- Chrome Floor Lamp;
- Holographic Mirror;
- Boutique Shelf.

Bonuses:

- 2 items: event token support;
- 4 items: rare-spawn support and room lighting upgrade;
- 6 items: VIP room treatment plus stronger Y2K event rewards.

## Plasma TV Diva

Plasma TV is the first top-tier collectible and should make the player
understand Diva value.

### Identity

- large animated tech centerpiece;
- screen glow changes room ambience;
- Y2K visual prestige;
- strong association with starting-board control.

### Acquisition

- guaranteed Plasma TV fragment from specific first-clear milestone levels;
- random Plasma TV fragments from eligible Y2K Mall levels;
- extra fragments from Y2K Mall events;
- very rare full Plasma TV drop from any level;
- duplicates convert into Diva fragments, animation progress, prestige variants,
  or upgrade materials.

### Gameplay Direction

Approved MVP active effect:

- start each level with one fixed Glitter Star on the board.

This keeps the first Diva effect readable, easy to tune, and immediately
understandable. Later upgrades or variants can add more expressive behaviors
such as generating an extra Y2K special after the first cascade or boosting a
special-tile combo once per level.

## Level Progression Guideline

Y2K Mall MVP target: 30 to 50 levels.

### Progression Structure

Y2K Mall should use 12-level floor chapters. The first playable is Y2K Mall
Floor 1. Completing a floor unlocks the next Y2K Mall floor and, at selected
milestones, can offer the player one new aesthetic Chapter 1 from three locked
world options.

The strength of the game is replayability: players return to completed levels
for item fragments, rare drops, higher difficulty, better Style Stars, improved
rating stars, and stronger room builds. Floor chapters should organize that
replay loop while the broader map lets players branch into aesthetics they
actually want.

Each floor can introduce a new backdrop, decor emphasis, blocker, objective mix,
or room reward. Future worlds can use different chapter themes that fit their
fantasy, but the core progression should remain readable: continue this
aesthetic, or choose a newly unlocked one.

Example chapter structure:

| Floor chapter | Level range | Fantasy | Design purpose |
| --- | ---: | --- | --- |
| Atrium Arrival | 1-5 | escalators, glass railings, sparkly entrance | Basic matching, Style Stars, first capture |
| Boutique Row | 6-15 | fashion displays, lip gloss, shopping bags | Display Glass, early decor, first 2-piece threshold |
| Food Court Glow | 16-25 | trays, neon signs, soda cups, tables | Drop objectives, Checkout Zone, fragment farming |
| Arcade Wing | 26-35 | glossy machines, CDs, mirror balls, prizes | Specials, combo scoring, stronger room builds |
| VIP After Hours | 36-45 | dark mall, velvet rope, TV glow | Plasma TV fragments, rare spawns, harder blockers |
| Event Preview | 46-50 | rotating seasonal mall activation | Replay hook, first event bridge |

### Level Bands

| Band | Levels | Goals |
| --- | ---: | --- |
| Tutorial | 1-5 | Basic matching, first capture, first item placement |
| Early collection | 6-15 | Display Glass, fragments, 2 active slots, first set threshold |
| Capture expansion | 16-25 | Gift Wrap, Checkout Zone, shopping bag drops, 3 active slots |
| Buildcrafting | 26-35 | More set choices, rare item fragments, room upgrades |
| Diva tease | 36-45 | Plasma TV milestone fragments, rare spawns, harder blockers |
| Event bridge | 46-50 | VIP event preview, replay challenge, first Y2K event hook |

### Onboarding Critical Path

1. Level 1: basic match and Style Stars.
2. Level 2: special tile creation.
3. Level 3: Display Glass.
4. Level 4: two simultaneous objectives.
5. Level 5: first decor capture, reward reveal, room unlock, and Bubble Lamp placement.
6. Level 6: first room power visibly helps.
7. Level 7-10: unlock second active slot and collect enough items for first 2-piece threshold.
8. Level 10-12: introduce room upgrade or active slot expansion.
9. Level 15+: first rare item target.
10. Late World 1: Plasma TV Diva fragment milestone.

## Event Concepts

Y2K Mall events should reinforce the world fantasy and collection loop.

### VIP After Hours

- limited event boards with darker mall lighting;
- VIP tokens as Event Currency;
- Velvet Rope and Plasma TV fragment boosts;
- leaderboard based on event progress, not hard PvP pressure;
- event shop with swatches, room lighting, and fragments.

### Bubblegum Sale

- shopping-bag drop objectives;
- temporary boutique shelves and pink swatches;
- extra Mall Rat Royalty fragments;
- rewarded ad option for bonus Style Stars after completion.

### CD Release Weekend

- CD Burst-focused levels;
- CD Stack and poster variants;
- replay older levels with CD fragment overlays;
- score leaderboard for CD combo chains.

### Plasma TV Spotlight

- Diva fragment milestones;
- rare full-item drop promotion;
- Plasma TV room animation preview;
- free and premium cosmetic track with no paid-only power.

## UI Guidelines

Y2K Mall UI should use:

- glass capsule panels;
- glossy objective icons;
- pink-purple-aqua highlights;
- sparkles for reward moments;
- clear move count and objective tray;
- room power panel before level start;
- bottom navigation for Shop, Room, World, Collection, Profile.

### Required Screens

- World map / level list;
- level pre-start with active room powers;
- match board;
- reward screen with Style Stars and captures;
- item reveal card;
- Y2K room editor;
- collection book filtered by Y2K Mall;
- Plasma TV Diva progress panel;
- event panel.

## Economy And Rewards

Y2K Mall uses:

- Style Stars from level score;
- World Tokens for Y2K-specific upgrades;
- Fragments for item unlocks/upgrades;
- Event Currency for limited Y2K events;
- Gems only for optional cosmetics, convenience, bundles, or permanent access
  to rotating aesthetic bundles.

Normal wins can award:

- Style Stars;
- rating stars;
- Y2K World Tokens;
- fragments;
- decor captures;
- event tokens if active;
- collection progress.

Failed or abandoned levels do not keep full decor captures. They may keep some
fragments, event currency, or low-stakes progress depending on mode.

## Monetization Boundaries

Allowed:

- optional rewarded ads after levels, failures, daily rewards, shop refresh,
  room upgrades, energy, and events;
- Y2K cosmetic variants;
- room skins and lighting;
- board frames;
- support-pack cosmetics;
- permanent access to rotating aesthetic bundles when paired with continued
  gameplay unlocks.

Avoid:

- paid-only Plasma TV power;
- forced ads;
- aggressive failure popups;
- paid-only leaderboard dominance;
- limited decor with no earn path or rerun clarity.

## Social And Showcase Direction

Y2K Mall social showcase should start simple:

- room card showing the Y2K lounge;
- Style Score;
- active set badges;
- Plasma TV progress or active Diva status;
- favorite item highlight;
- friend/cohort comparison before global pressure.

The room image must still read clearly when scaled to a small social card.

## MVP Checklist

Y2K Mall MVP should include:

- 30 to 50 levels;
- 6 readable core tiles;
- 3 core specials;
- 3 to 4 blockers/elements;
- at least 3 objective families;
- 25 to 40 decor items;
- one Y2K lounge room shell;
- hybrid placement zones and subslots;
- 2 to 3 active normal slots;
- locked Diva slot or early Diva unlock;
- Plasma TV Diva prototype;
- Plasma TV starts each level with one fixed Glitter Star;
- 2 to 3 named sets;
- 2/4/6+ threshold logic;
- Style Stars as score currency;
- rating stars as 1-3 completion rating;
- one event prototype;
- one social showcase card prototype.

## Open Questions

1. Should Y2K World Tokens have a themed name, or stay generic by world?
2. How many Y2K room zones are needed for MVP?
3. Which six tile icons are final for first playable readability?
4. Should Lip Gloss be a core tile or an event/collection object?
5. Which event should ship first: VIP After Hours, Bubblegum Sale, CD Release
   Weekend, or Plasma TV Spotlight?
6. How many Plasma TV fragments should be needed for unlock?
7. How rare should very rare full Diva drops be?
8. Should Y2K Mall introduce off-aesthetic affinity at all, or leave that for
    World 2+?
