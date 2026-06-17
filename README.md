# AESTHETICA

AESTHETICA is a mobile-first collectible match-3 game where players clear
themed boards, capture decor from play, and place those items in aesthetic rooms
that function as gameplay loadouts.

The current first playable targets **Y2K Mall Floor 1**: a 12-level native iOS
slice that proves the loop from board play to decor capture, room placement,
active room powers, set progress, replay, and local persistence.

## Current Status

This repository is cleared for M0 planning and implementation, but no playable
app is assumed to exist yet.

M0 is the native iOS project spine:

- SwiftUI app shell and route placeholders;
- SpriteKit board host with a 7x7 first-playable layout;
- pure Swift modules for game rules and services;
- bundled Codable JSON content;
- local JSON save v1;
- debug reset, inspect, and seed controls;
- XCTest coverage for content, save, chapter/unlock state, dimensions, room
  constraints, active loadout constraints, and perk definitions.

M0 does not include match-3 gameplay, reward resolution, room editor behavior,
production art, backend services, monetization, cloud save, social systems, or
playable post-Floor-1 chapters.

## Scope Lock

`dev-doc/main/MVP-SCOPE.md` is the first-playable scope lock. If counts conflict
elsewhere, use that document.

Current first-playable target:

| Surface | Target |
| --- | --- |
| World/chapter | Y2K Mall Floor 1 |
| Levels | 12 authored levels |
| Board size | 7x7 |
| Tiles | 6 Y2K Mall tiles |
| Specials | 3 |
| Board elements | 2 |
| Objective families | 3 |
| Decor items | 12 |
| Functional perks | 6 |
| Room | 1 Y2K lounge shell |
| Room zones | 6 |
| Active slots | 2 normal slots |
| Sets | 1 named set with 2/4/6 thresholds |
| Persistence | local save only |

Progression uses 12-level aesthetic chapters. Completing a chapter unlocks the
next same-aesthetic chapter and can offer a player-selected new aesthetic
Chapter 1 from three options. First playable represents that future unlock state
in data, but only Y2K Mall Floor 1 is playable.

## Documentation Entry Points

Start here:

- `AGENTS.md` - repository operating contract for agents.
- `dev-doc/main/OVERVIEW.md` - project summary and reading guide.
- `dev-doc/main/TOC.md` - active documentation index and routing.
- `dev-doc/main/TODO.md` - current active work queue.
- `dev-doc/main/M0-IMPLEMENTATION-PLAN.md` - ordered M0 execution plan.

Core implementation references:

- `dev-doc/main/IOS-M0-BUILD-LOCK.md`
- `dev-doc/main/TECHNICAL-ARCHITECTURE.md`
- `dev-doc/main/DATA-SCHEMAS.md`
- `dev-doc/main/CONTENT-LIST-Y2K-FIRST-PLAYABLE.md`
- `dev-doc/main/LEVEL-DESIGN-FIRST-12.md`
- `dev-doc/main/UI-FLOW-FIRST-PLAYABLE.md`
- `dev-doc/main/QA-ACCEPTANCE-CHECKLIST.md`

## Development Rules

- Keep first playable native iOS unless the scope lock changes.
- Prefer SwiftUI for app shell/screens and SpriteKit for the board surface.
- Keep board rules, objectives, rewards, effects, inventory, room placement,
  content validation, and save logic in pure Swift modules.
- Keep content data-driven and world-agnostic where possible.
- Do not hardcode Y2K assumptions into reusable engines.
- Do not add playable additional worlds before first-playable acceptance.
- Do not add backend, account, cloud save, monetization, social, or live-ops
  systems during M0.

## Verification

Before opening a PR, run the smallest verification that covers the changed work.
For documentation-only PRs, check that referenced markdown files exist and that
scope/routing docs stay consistent.

For M0 implementation PRs, expected verification will include:

- iOS app target builds;
- XCTest target builds and passes;
- content registry validation passes with bundled first-playable content;
- debug save reset and inspect paths work;
- the board route displays a data-defined 7x7 placeholder grid.

## PR Expectations

PRs should be narrow and tied to the active milestone. For M0, prefer small
vertical PRs that make the project spine easier to validate:

1. app/test target scaffold;
2. SwiftUI routing shell;
3. SpriteKit board host placeholder;
4. Codable content models and bundled JSON;
5. content validation;
6. save v1 and debug surface;
7. M0 XCTest gates.

If implementation discovers a mismatch with the docs, update the owning
`dev-doc/main/` document in the same PR and explain the reason.
