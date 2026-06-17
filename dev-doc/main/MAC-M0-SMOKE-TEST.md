# Mac M0 Smoke Test

## Purpose

Use this checklist after moving the repository to a Mac. It verifies the M0
native iOS spine before any M1 gameplay work starts.

## Prerequisites

- Xcode 15 or newer.
- XcodeGen installed:

```bash
brew install xcodegen
```

- An Apple ID signed into Xcode.
- For phone testing, an iPhone with Developer Mode enabled.

## Generate Project

From the repository root:

```bash
xcodegen generate
open Aesthetica.xcodeproj
```

If Xcode reports a signing error, select the `AestheticaApp` target, open
`Signing & Capabilities`, choose your team, and change the bundle identifier to
a unique value such as `com.<your-name>.aesthetica`.

## Simulator Smoke Test

In Xcode:

1. Select the `Aesthetica` scheme.
2. Select an iPhone simulator.
3. Run the test action.
4. Run the app.

Expected:

- The app builds.
- The test target builds and runs.
- The app opens to `Y2K Mall Floor 1`.
- The chapter map shows 12 levels.
- The Debug route shows `Content validation passed`.
- The Board route displays a stable 7x7 placeholder grid.
- Debug seed can be set, then inspected in save JSON.
- Reset Save restores seed to `0` and initial progression.

## iPhone Smoke Test

1. Connect the iPhone by USB or enable wireless debugging.
2. Trust the Mac on the device.
3. Enable Developer Mode on the device:
   `Settings > Privacy & Security > Developer Mode`.
4. Select the iPhone as the run destination.
5. Run the app from Xcode.

Expected:

- Install succeeds without backend, account, network, payment, or cloud-save
  dependency.
- Chapter Map, Level Pre-Start, Board, Reward, Item Reveal, Room Editor,
  Collection, and Debug are reachable.
- Board route renders the 7x7 grid from bundled level data.
- No match resolution, legal swaps, cascades, capture logic, reward resolution,
  room editor behavior, production art, audio, monetization, accounts, backend,
  cloud save, social, live events, or extra playable worlds are present.

## Stop Point

If any item above fails, fix M0 before starting M1. M1 should begin only after
the project builds, tests run, content validates, save reset/inspect works, and
the board placeholder renders on simulator or phone.
