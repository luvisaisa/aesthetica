# Y2K First-Playable Content List

## Purpose

This file is the exact content manifest for the first playable. It turns `MVP-SCOPE.md` counts into named implementation targets.

## Tiles

Exactly 6 tiles:

| Id | Name | Readability role | Gameplay association |
| --- | --- | --- | --- |
| `flip_phone` | Flip Phone | Tall pink rectangle | Early collect target, targeting fantasy |
| `purple_heart` | Purple Heart Gem | Rounded purple heart | Comfort, set, score fantasy |
| `blue_star` | Blue Star | Aqua angular star | Special creation and Style Stars |
| `shopping_bag` | Shopping Bag | Blocky bag silhouette | Drop/capture and reward fantasy |
| `mirror_ball` | Mirror Ball | Chrome circle | Burst special and Diva tease |
| `cd` | CD | Silver disc with rainbow mark | Color clear and collection |

## Specials

Exactly 3 specials:

| Id | Name | Creation | Effect |
| --- | --- | --- | --- |
| `glitter_star` | Glitter Star | 4 in a row | Clears one row or column. |
| `mirror_ball_pop` | Mirror Ball Pop | L or T match | Clears radius 1 around activation cell. |
| `cd_burst` | CD Burst | 5 in a row | Clears all tiles of a selected tile id. |

## Board Elements

Exactly 2 board elements:

| Id | Name | Behavior |
| --- | --- | --- |
| `display_glass` | Display Glass | Single or double-hit blocker cleared by adjacent matches or specials. |
| `checkout_zone` | Checkout Zone | Bottom-row capture zone for drop objects. |

## Decor Items

Exactly 12 first-playable decor items:

| Id | Name | Category | Size | Rarity | Functional role | Set |
| --- | --- | --- | --- | --- | --- | --- |
| `bubble_lamp` | Bubble Lamp | Lighting | Medium | Rare | Special creation support | Bubblegum Lounge |
| `heart_pillow` | Heart Pillow | Seating | Tiny | Common | Small cascade score bonus | Bubblegum Lounge |
| `glitter_rug` | Glitter Rug | Floor | Medium | Uncommon | Start-level blocker chip | Bubblegum Lounge |
| `purple_sofa` | Purple Sofa | Seating | Large | Epic | Cascade score bonus | Bubblegum Lounge |
| `heart_neon_sign` | Heart Neon Sign | Wall | Medium | Rare | Objective rescue placeholder, not active in first 12 | Bubblegum Lounge |
| `glass_coffee_table` | Glass Coffee Table | Surface | Medium | Rare | Capture hit bonus | Bubblegum Lounge |
| `cd_stack` | CD Stack | Collectible | Tiny | Common | CD Burst charge support | None |
| `designer_bags` | Designer Shopping Bags | Collectible | Small | Uncommon | Fragment bonus from capture rewards | None |
| `flip_phone_display` | Flip Phone Display | Tech | Small | Uncommon | Targeting flavor, inactive first playable | None |
| `lip_gloss_tray` | Lip Gloss Tray | Surface | Tiny | Common | Style score filler | None |
| `chrome_floor_lamp` | Chrome Floor Lamp | Lighting | Medium | Uncommon | Special activation score bonus | None |
| `plasma_tv` | Plasma TV | Diva/Tech | Diva | Diva | Locked progress; debug/milestone starts with Glitter Star | VIP After Hours later |

## Functional Perks

Exactly 6 working perks:

| Id | Item | Trigger | Effect |
| --- | --- | --- | --- |
| `perk_bubble_lamp_star` | Bubble Lamp | `startLevel` | Once per level, place one `glitter_star` special at the seeded `bubble_lamp_star_cell` from level data before the first move. |
| `perk_glass_table_capture` | Glass Coffee Table | `beforeCaptureHit` | Once per level, the first valid adjacent hit against a decor drop object applies 2 capture hits instead of 1. |
| `perk_purple_sofa_combo` | Purple Sofa | `afterCascade` | Every cascade chain with chain index 3 or higher multiplies score from that cascade by 1.10. |
| `perk_cd_stack_charge` | CD Stack | `afterSpecialActivated` | Once per level, the first `cd_burst` activation adds +1 progress to the lowest remaining collect-tile objective. |
| `perk_designer_bags_fragments` | Designer Shopping Bags | `afterWinReward` | Once per replay win, if the level captured at least one drop object, grant +1 fragment for the first captured object's `itemId`. |
| `perk_glitter_rug_chip` | Glitter Rug | `startLevel` | Once per level, damage the Display Glass cell with the lowest row, then lowest column, before the first move. |

## Named Set

Exactly 1 named set:

**Bubblegum Lounge**

Items:

- Bubble Lamp;
- Heart Pillow;
- Glitter Rug;
- Purple Sofa;
- Heart Neon Sign;
- Glass Coffee Table.

Thresholds:

| Threshold | Gameplay | Visual |
| --- | --- | --- |
| 2 placed | +25 style score and first special-creation badge | Soft pink room glow |
| 4 placed | +75 style score and +5% cascade score in Y2K levels | Brighter neon accents |
| 6 placed | +150 style score and Glitter Star effects score +10% | Full Bubblegum Lounge badge |

Only the 2-piece threshold must be reachable in the first-time critical path. Higher thresholds can be reached through replay and fragment completion.

## Room Zones

Exactly 6 room zones:

| Id | Name | Accepted content |
| --- | --- | --- |
| `sofa_zone` | Sofa Zone | Seating, pillows, large comfort items. |
| `tv_wall` | TV Wall | Tech, wall decor, Diva placeholder. |
| `coffee_table` | Coffee Table | Surface, tiny collectibles, phones, CDs, lip gloss. |
| `floor_center` | Floor Center | Rug, table, display stand, medium floor items. |
| `left_lighting` | Left Lighting | Lamps, neon, lighting items. |
| `right_display` | Right Display | Plants, bags, shelves, collectible stands. |

## Reward Sources

| Source | Rewards |
| --- | --- |
| First clear | Style Stars, Y2K World Tokens, fixed item fragments or direct starter item. |
| Replay win | Style Stars, lower Y2K World Tokens, fragment chance for level-linked item. |
| Captured object | Item fragment or direct item, granted only on win. |
| Rating improvement | Bonus Style Stars once per star improvement. |
| Set milestone | Style score and visual badge only in first playable. |

## Fragment Rules

- Normal first-playable items unlock at 3 fragments unless awarded directly by tutorial.
- Common filler items can be direct first-clear rewards.
- Rare and Epic items use fragments first.
- Replay fragment bonus is capped to one item-linked fragment per replay win.
- Full decor captures require a win.
- Plasma TV fragments are visible as locked progress only; full Diva acquisition is outside first playable.
