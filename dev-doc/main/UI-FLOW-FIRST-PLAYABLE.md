# First-Playable UI Flow

## Purpose

This document defines the first-playable screen flow. It covers the first-time user path, replay path, and basic empty, loading, and error states.

## Screen List

| Screen | Purpose |
| --- | --- |
| Chapter Map | Select unlocked Y2K Mall Floor 1 levels and see replay targets. |
| Level Pre-Start | Confirm objectives, active room powers, and rewards. |
| Board | Play the match-3 level. |
| Reward | Show score, Style Stars, rating stars, fragments, and captures. |
| Item Reveal | Celebrate new decor or fragment milestones. |
| Room Editor | Place decor, equip active powers, view set progress. |
| Collection | Browse owned, locked, and fragment-progress Y2K items. |

## First-Time User Path

1. Chapter Map opens to Y2K Mall Floor 1, Level 1.
2. Level Pre-Start for Level 1 shows moves, collect objective, and no active room powers.
3. Board teaches swaps, matches, moves, and collect progress.
4. Reward screen shows Style Stars and unlocks Level 2.
5. Levels 2-4 introduce Glitter Star, Display Glass, and two-objective play.
6. Level 5 introduces decor capture.
7. Reward screen routes to Item Reveal for Bubble Lamp.
8. Room Editor opens with Bubble Lamp placement prompt.
9. Player places Bubble Lamp and equips it in active slot 1.
10. Level Pre-Start for Level 6 shows Bubble Lamp active power.
11. Level 7 unlocks active slot 2; Level 10 creates the first strong second-equip moment and set progress beat.
12. Level 12 unlocks Collection and replay prompts.

## Replay Path

1. Player selects a completed level from Chapter Map.
2. Level Pre-Start shows best rating, replay rewards, and active powers.
3. Board plays normally with current room powers.
4. Reward screen compares new score and rating to best previous result.
5. Replay rewards grant Style Stars and eligible fragments.
6. Collection or Room Editor shows updated progress if fragments unlock an item.

## Chapter Map

Required content:

- Y2K Mall title;
- 12 level nodes;
- locked and unlocked states;
- completed state with rating stars;
- replay reward indicator on completed levels;
- room shortcut;
- collection shortcut;
- future locked chapter state for Y2K Mall Floor 2 and new aesthetic choices can
  be represented, but first playable does not route into those chapters.

Empty/loading/error states:

- Loading: show simple Y2K Mall loading panel and no interactive level nodes.
- Empty content: show data error because first playable must always include 12 levels.
- Broken save: offer local save reset after showing a clear warning.

## Level Pre-Start

Required content:

- level number;
- objectives;
- move count;
- possible first-clear and replay rewards;
- active room powers;
- set bonus summary if active;
- start button;
- room edit shortcut.

Rules:

- if no active powers exist, show an empty active tray, not a tutorial essay;
- if an active slot is unlocked but empty, allow direct route to Room Editor;
- if level data is invalid, block start and show a content error.

## Board

Required content:

- 7x7 board;
- move count;
- objective tray;
- score/Style Stars preview;
- pause/restart control;
- selected tile state;
- special activation feedback;
- blocker hit feedback;
- capture/drop progress.

Error states:

- no legal moves: reshuffle if possible; if not possible, reload deterministic board and log defect;
- content reference missing: fail level load before board appears;
- save write failure: allow play to finish, then show retry save action on reward.

## Reward Screen

Required content:

- win or fail state;
- score;
- rating stars;
- Style Stars earned;
- Y2K World Tokens earned;
- fragments earned;
- captured item results;
- replay/rating improvement message when relevant;
- continue button.

Rules:

- failed levels do not grant full captured decor;
- partial fragment retention must be explicit in reward data;
- first clear rewards should be separated from replay rewards.

## Item Reveal

Required content:

- item name;
- rarity;
- category;
- size;
- set membership if any;
- perk summary if active eligible;
- placement action if owned;
- fragment progress if not yet owned.

Rules:

- item reveal appears for new direct items and fragment unlocks;
- fragment-only progress can use a smaller reveal panel;
- Plasma TV appears as locked progress, not full ownership.

## Room Editor

Required content:

- Y2K lounge shell;
- 6 authored zones;
- item drawer with owned and placeable items;
- selected item card;
- active loadout tray with 2 slots;
- Bubblegum Lounge set panel;
- style score;
- collection shortcut.

Rules:

- invalid placement shows zone conflict state;
- active slots accept only owned active-eligible items;
- placing set items updates set progress immediately;
- no pixel-perfect placement requirement.

## Collection

Required content:

- Y2K item list;
- owned, locked, and fragment-progress states;
- filters for rarity, category, set, and active eligible;
- source hints for locked items;
- Plasma TV locked progress panel.

Empty/loading/error states:

- loading: skeleton item cards;
- no owned items: valid only before Level 5, route back to levels;
- invalid item data: show content error with item id in development builds.
