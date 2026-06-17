# First-Playable Art Direction

## Purpose

This document defines practical art rules for prototype assets. The goal is readable Y2K Mall gameplay, not final marketing-quality art.

## Visual Target

Y2K Mall should feel glossy, cute-premium, and collectible:

- bubblegum pink;
- lilac;
- aqua;
- chrome;
- pearly white;
- soft neon;
- mall glass and boutique lighting.

The board must stay more readable than the room. The room can be dense and expressive; the board must be fast to parse.

## Board Tiles

Rules:

- each tile must have a distinct silhouette before color is added;
- icon shape must read at small phone size;
- idle animation must not change the silhouette;
- selected state uses a clear outline or glow;
- objective tray icon must match board icon;
- avoid relying on pink-vs-purple alone.

Tile direction:

| Tile | Shape | Material |
| --- | --- | --- |
| Flip Phone | Tall rounded rectangle with hinge line | Glossy pink plastic |
| Purple Heart Gem | Rounded heart | Purple gem/glass |
| Blue Star | Five-point chunky star | Aqua glass |
| Shopping Bag | Square bag with handle | Pink boutique paper |
| Mirror Ball | Circle with facet marks | Chrome disco |
| CD | Disc with center hole | Silver rainbow foil |

## Specials

| Special | Visual rule |
| --- | --- |
| Glitter Star | Directional row/column indicator before activation. |
| Mirror Ball Pop | Radius preview pulse; burst VFX clears quickly. |
| CD Burst | Target tile type highlight before clear. |

Special VFX should finish quickly and never hide objective counters.

## Board Elements

Display Glass:

- translucent overlay with visible crack states;
- hit state must be visible without animation;
- cleared state must reveal the tile cleanly.

Checkout Zone:

- bottom-row register pad or glossy capture lane;
- drop object destination must be visible from level start;
- capture animation should move downward into the zone.

## Room

Y2K lounge direction:

- cozy mall boutique hangout;
- purple sofa anchor;
- TV wall focal area;
- glass coffee table;
- neon and bubble lighting;
- chrome display touches;
- room snapshot readable as a small card.

First-playable zones must be visually distinct:

- Sofa Zone;
- TV Wall;
- Coffee Table;
- Floor Center;
- Left Lighting;
- Right Display.

## Item Cards

Item cards need:

- item image;
- name;
- rarity;
- category icon;
- size icon;
- set badge when relevant;
- active perk icon if active eligible;
- fragment progress if locked.

Rarity treatment:

| Rarity | Treatment |
| --- | --- |
| Common | Clean white/pink card edge. |
| Uncommon | Aqua accent. |
| Rare | Lilac glow. |
| Epic | Chrome and magenta accent. |
| Diva | Animated TV glow frame, locked progress in first playable. |

## Mobile Readability Constraints

- Board tile icon area should stay visually larger than decorative bevels.
- Text inside buttons and cards must not wrap awkwardly or overlap icons.
- Objective tray must fit three objective counters.
- Move count must remain visible during VFX.
- Room item labels should appear in selected/item-card context, not over every placed item.
- Do not use heavy blur behind gameplay text.
- Avoid one-note purple-only screens; use chrome, aqua, white, and pink contrast.

## Placeholder Asset Rules

Prototype placeholders are allowed if they preserve readability:

- use clean vector-like silhouettes or simple raster icons;
- label internal asset files by item id or tile id;
- use final-ish color families so readability tests are meaningful;
- no stock images that do not match the object;
- no placeholder that changes gameplay footprint;
- no final-balance decisions based on unreadable placeholder art.

## VFX Rules

- Match clear: short sparkle and pop.
- Cascade: subtle trailing glint.
- Capture: object wiggle, progress pip, then item-card transition.
- New item: glossy card reveal, short shine pass.
- Set threshold: room glow pulse, then static badge.
- Failure: no aggressive effects; keep retry readable.

