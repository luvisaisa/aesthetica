# First-Playable QA Acceptance Checklist

## Purpose

Use this checklist to accept or reject the first playable. It covers manual QA for board behavior, objectives, rewards, persistence, room placement, active powers, set progress, replay, mobile readability, and future regression checks.

## Build Setup

| Check | Status |
| --- | --- |
| [ ] Build opens without backend, payment, account, or network dependency. |  |
| [ ] Local save can be reset. |  |
| [ ] Y2K Mall loads with 12 levels. |  |
| [ ] Content validation reports no missing ids. |  |

## Board Logic

| Check | Status |
| --- | --- |
| [ ] Legal adjacent swaps work. |  |
| [ ] Illegal swaps are rejected and do not consume moves. |  |
| [ ] Matches of 3 clear correctly. |  |
| [ ] Matches of 4 create Glitter Star. |  |
| [ ] L/T matches create Mirror Ball Pop. |  |
| [ ] Matches of 5 create CD Burst. |  |
| [ ] Cascades resolve and terminate. |  |
| [ ] Refill does not create soft-locks. |  |
| [ ] Fail state triggers at 0 moves when objectives remain. |  |
| [ ] Win state triggers only when objectives are complete. |  |

## Objectives

| Check | Status |
| --- | --- |
| [ ] Collect-tile objectives count matches and cascades. |  |
| [ ] Display Glass clear objectives count blocker clears. |  |
| [ ] Capture/drop objectives count Checkout Zone captures. |  |
| [ ] Objective tray updates immediately. |  |
| [ ] Multi-objective levels show all counters clearly. |  |
| [ ] Level 12 requires two captures and handles both correctly. |  |

## Rewards

| Check | Status |
| --- | --- |
| [ ] First-clear rewards are granted once. |  |
| [ ] Replay rewards are granted on replay wins. |  |
| [ ] Rating star improvement grants the intended bonus once. |  |
| [ ] Captured full decor is kept only after a win. |  |
| [ ] Fragment rewards persist. |  |
| [ ] Item reveal appears for new items and fragment unlocks. |  |
| [ ] Plasma TV appears as locked progress, not owned by default. |  |

## Persistence

| Check | Status |
| --- | --- |
| [ ] Completed levels remain complete after restart. |  |
| [ ] Best score and rating stars persist. |  |
| [ ] Style Stars and Y2K World Tokens persist. |  |
| [ ] Owned items persist. |  |
| [ ] Fragments persist. |  |
| [ ] Room placements persist. |  |
| [ ] Active loadout persists. |  |
| [ ] Save reset returns to clean first-run state. |  |

## Room Placement

| Check | Status |
| --- | --- |
| [ ] Y2K lounge shows 6 authored zones. |  |
| [ ] Owned items appear in placement drawer. |  |
| [ ] Compatible items can be placed. |  |
| [ ] Incompatible category or size is rejected. |  |
| [ ] Removing an item updates room state. |  |
| [ ] Placement does not require pixel-perfect drag. |  |
| [ ] Style score updates after placement changes. |  |

## Active Powers

| Check | Status |
| --- | --- |
| [ ] Active slot 1 unlocks after first room placement. |  |
| [ ] Active slot 2 unlocks after Level 7 clear. |  |
| [ ] Bubble Lamp power visibly affects a later level. |  |
| [ ] Glass Coffee Table capture bonus applies once per level. |  |
| [ ] Purple Sofa cascade score bonus applies after cascades. |  |
| [ ] CD Stack, Designer Shopping Bags, and Glitter Rug effects trigger only under valid conditions. |  |
| [ ] Pre-start screen lists active powers accurately. |  |

## Set Progress

| Check | Status |
| --- | --- |
| [ ] Bubblegum Lounge tracks placed items, not merely owned items. |  |
| [ ] 2-piece threshold can be reached in first playable. |  |
| [ ] 4-piece and 6-piece thresholds display locked/progress states if not reached. |  |
| [ ] Set bonus changes style score. |  |
| [ ] Set visuals do not imply unavailable gameplay power. |  |

## Replay

| Check | Status |
| --- | --- |
| [ ] Completed levels can be replayed. |  |
| [ ] Replay does not reset first-clear state. |  |
| [ ] Replay can improve rating stars. |  |
| [ ] Replay can grant valid fragment rewards. |  |
| [ ] Replay rewards are visible before starting a completed level. |  |

## Mobile Readability

| Check | Status |
| --- | --- |
| [ ] Board tiles are distinguishable at target phone width. |  |
| [ ] Objective tray fits three counters. |  |
| [ ] Move count remains visible during VFX. |  |
| [ ] Special effects do not obscure board decisions. |  |
| [ ] Room zones are tappable. |  |
| [ ] Item cards do not clip text. |  |
| [ ] Loading, empty, and error states are readable. |  |

## Regression Checklist

Run this after future prototype changes:

| Check | Status |
| --- | --- |
| [ ] Content validation still passes. |  |
| [ ] Level 1 can be completed from clean save. |  |
| [ ] Level 5 still grants first room placement flow. |  |
| [ ] Level 12 still unlocks collection/replay flow. |  |
| [ ] All six perks still trigger correctly. |  |
| [ ] No save migration data is lost. |  |
| [ ] No new paid, backend, event, or social dependency entered first-playable path. |  |
