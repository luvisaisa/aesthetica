# AESTHETICA Data Schemas

## Purpose

This document defines practical first-playable data shapes. Examples use compact
schema notation for clarity; the native iOS implementation should express these
as Swift `Codable` models backed by bundled JSON.

## Shared Types

```ts
type Id = string;
type WorldId = "y2k_mall";
type ChapterId = "y2k_mall_floor_1";
type Rarity = "common" | "uncommon" | "rare" | "epic" | "diva";
type ItemSize = "tiny" | "small" | "medium" | "large" | "statement" | "diva";
type ItemCategory = "lighting" | "seating" | "surface" | "wall" | "floor" | "plant" | "tech" | "collectible" | "statement" | "diva";
type Trigger = "startLevel" | "afterCascade" | "beforeCaptureHit" | "afterSpecialActivated" | "afterWinReward";
```

## World

```ts
type WorldDefinition = {
  id: WorldId;
  name: string;
  firstPlayable: boolean;
  chapterIds: ChapterId[];
  tileIds: Id[];
  specialIds: Id[];
  boardElementIds: Id[];
  roomId: Id;
  currencyIds: ["style_stars", "y2k_tokens", "fragments"];
};
```

First playable has one playable world and chapter: `y2k_mall` /
`y2k_mall_floor_1`.

## Chapter

```ts
type ChapterDefinition = {
  id: ChapterId;
  worldId: WorldId;
  displayName: "Y2K Mall Floor 1";
  chapterIndex: number;
  levelIds: Id[];
  unlocksNextChapterId?: Id;
  unlockChoiceIdAfterComplete?: Id;
  baseDifficultyTier: number;
};
```

Future chapter completion can unlock the next same-aesthetic chapter and an
aesthetic unlock choice. First playable only needs to represent this state; it
does not need playable non-Y2K content.

## Level

```ts
type LevelDefinition = {
  id: Id;
  worldId: WorldId;
  chapterId: ChapterId;
  index: number;
  board: BoardDefinition;
  moves: number;
  objectives: ObjectiveDefinition[];
  rewards: RewardBundleDefinition;
  tutorialBeat?: string;
  unlocks?: UnlockDefinition[];
};
```

## Board

```ts
type BoardDefinition = {
  width: 7;
  height: 7;
  tilePool: Id[];
  seedKey: string;
  blockers?: BoardElementPlacement[];
  dropObjects?: DropObjectPlacement[];
  fixedTiles?: FixedTilePlacement[];
};
```

```ts
type BoardElementPlacement = {
  elementId: "display_glass";
  cells: Cell[];
  hitPoints: 1 | 2;
};

type DropObjectPlacement = {
  objectId: Id;
  itemId: Id;
  startCell: Cell;
  captureZoneId: "checkout_zone";
  rewardOnWin: RewardDefinition;
};

type FixedTilePlacement = {
  tileId: Id;
  cell: Cell;
};

type Cell = { row: number; col: number };
```

## Tiles

```ts
type TileDefinition = {
  id: Id;
  worldId: WorldId;
  displayName: string;
  iconRole: "flip_phone" | "heart_gem" | "blue_star" | "shopping_bag" | "mirror_ball" | "cd";
  colorTag: string;
  silhouette: string;
  createsSpecialBias?: Id;
};
```

## Specials

```ts
type SpecialDefinition = {
  id: "glitter_star" | "mirror_ball_pop" | "cd_burst";
  displayName: string;
  creation: "match4" | "matchLT" | "match5";
  effect: "clearLine" | "clearRadius" | "clearTileType";
  params: Record<string, number | string>;
};
```

## Board Elements

```ts
type BoardElementDefinition = {
  id: "display_glass" | "checkout_zone";
  displayName: string;
  behavior: "blockerHitPoints" | "dropCaptureZone";
  blocksTileSwap: boolean;
  objectiveEvent: "blockerCleared" | "dropCaptured";
};
```

## Objectives

```ts
type ObjectiveDefinition =
  | { type: "collectTiles"; tileId: Id; count: number }
  | { type: "clearBlockers"; elementId: "display_glass"; count: number }
  | { type: "captureDropObject"; itemId: Id; count: number };
```

Objective families in first playable are collect tiles, clear blockers, and capture/drop decor.

## Decor Item

```ts
type DecorItemDefinition = {
  id: Id;
  displayName: string;
  worldId: WorldId;
  category: ItemCategory;
  size: ItemSize;
  rarity: Rarity;
  setIds: Id[];
  aestheticTags: string[];
  colorTags: string[];
  placement: PlacementRule;
  perkId?: Id;
  activeEligible: boolean;
  unlock: UnlockSourceDefinition;
  duplicateBehavior: "convertToFragments";
  fragmentUnlockCount?: number;
  upgrade?: UpgradeDefinition;
};
```

## Placement

```ts
type PlacementRule = {
  acceptedZoneTypes: string[];
  blocksSubslots?: number;
  requiresAnchor?: boolean;
};
```

## Perk

```ts
type PerkDefinition = {
  id: Id;
  displayName: string;
  trigger: Trigger;
  effect: "spawnSpecial" | "captureHitBonus" | "cascadeScoreBonus" | "specialChargeBonus" | "fragmentBonus" | "blockerStartDamage";
  value: number | string;
  limit?: "oncePerLevel" | "winOnly";
  worldAffinity?: WorldId;
  description: string;
};
```

## Set

```ts
type SetDefinition = {
  id: "bubblegum_lounge";
  displayName: "Bubblegum Lounge";
  itemIds: Id[];
  thresholds: {
    two: SetBonusDefinition;
    four: SetBonusDefinition;
    six: SetBonusDefinition;
  };
};

type SetBonusDefinition = {
  placedCount: 2 | 4 | 6;
  effectId?: Id;
  styleScoreBonus: number;
  roomVisual?: string;
};
```

## Rewards

```ts
type RewardBundleDefinition = {
  firstClear: RewardDefinition[];
  replay: RewardDefinition[];
  ratingStars?: RatingStarThreshold[];
};

type RewardDefinition =
  | { type: "styleStars"; amount: number }
  | { type: "worldTokens"; worldId: WorldId; amount: number }
  | { type: "itemFragments"; itemId: Id; amount: number }
  | { type: "decorItem"; itemId: Id }
  | { type: "unlock"; unlock: UnlockDefinition };

type RatingStarThreshold = {
  stars: 1 | 2 | 3;
  minScore: number;
};
```

## Aesthetic Unlock Choice

```ts
type AestheticUnlockChoiceDefinition = {
  id: Id;
  offeredWorldIds: Id[];
  pickCount: 1;
  difficultyScaleByUnlockOrder: boolean;
};
```

The intended future rule is one player-selected new aesthetic Chapter 1 from
three offered locked worlds. Difficulty should scale from chapter number and
world unlock order.

## Room

```ts
type RoomDefinition = {
  id: "y2k_lounge";
  worldId: WorldId;
  displayName: "Y2K Lounge";
  activeSlotCount: 2;
  zones: RoomZoneDefinition[];
};

type RoomZoneDefinition = {
  id: Id;
  displayName: string;
  zoneType: "sofa" | "tv_wall" | "coffee_table" | "floor_center" | "left_lighting" | "right_display";
  acceptedCategories: ItemCategory[];
  acceptedSizes: ItemSize[];
  subslotCount: number;
  anchorOnly?: boolean;
};
```

## Save Data

```ts
type SaveDataV1 = {
  schemaVersion: 1;
  settings: {
    reducedMotion: boolean;
    soundEnabled: boolean;
  };
  progress: {
    unlockedLevelIndex: number;
    completedChapterIds: Id[];
    unlockedChapterIds: Id[];
    unlockedWorldIds: Id[];
    pendingUnlockChoiceIds: Id[];
    completedLevels: Record<Id, LevelProgress>;
    tutorialFlags: Record<string, boolean>;
  };
  wallet: {
    styleStars: number;
    y2kTokens: number;
  };
  inventory: {
    ownedItems: Record<Id, OwnedItem>;
    fragments: Record<Id, number>;
  };
  room: {
    roomId: "y2k_lounge";
    placements: Record<Id, RoomPlacement>;
    activeLoadout: Id[];
  };
};
```

```ts
type LevelProgress = {
  completed: boolean;
  bestScore: number;
  bestRatingStars: 0 | 1 | 2 | 3;
  firstClearClaimed: boolean;
};

type OwnedItem = {
  itemId: Id;
  unlocked: boolean;
  upgradeLevel: number;
  obtainedAtLevelId?: Id;
};

type RoomPlacement = {
  itemId: Id;
  zoneId: Id;
  subslotIndex?: number;
};
```

## Validation Rules

- Every referenced id must exist.
- First playable must contain exactly 12 levels, 6 tiles, 3 specials, 2 board elements, 12 decor items, 6 perks, 1 named set, and 6 room zones.
- First playable levels must belong to `y2k_mall_floor_1`.
- Board dimensions must be data-defined; first-playable levels use 7x7.
- Future unlock choices must offer valid locked world ids and exactly one pick.
- All level rewards must reference valid item ids or currency ids.
- Active loadout items must be owned and active eligible.
- Room placements must satisfy zone category, size, and subslot rules.
- Set progress is derived from placed items, not manually saved.
