# Sudoku App Project Outline

## Goal
Build a fast, polished Sudoku mobile app in Flutter with no ads, focused on responsive gameplay and standard Sudoku functionality.

## Platform target
- Primary: Android
- Secondary later: iOS

## Product direction
This app is intended to replace a typical ad-heavy Sudoku phone app with a clean, responsive local-first experience.

## Core feature set

### Must-have
- New game
- Difficulty selection
- 9x9 Sudoku board
- Cell selection
- Number pad
- Pencil/notes mode
- Undo
- Erase
- Timer
- Mistake tracking
- Configurable mistake cap
- Win/loss states
- Local puzzle loading
- Save/resume current game

### Nice-to-have
- Haptics
- Stats
- Streaks
- Themes
- Hint system
- Daily challenge
- Optional score system

## Out of scope for now
- Online accounts
- Cloud sync
- Multiplayer
- In-app puzzle generation
- Monetization
- Ads

## Architectural principles
- Flutter + Dart
- Separation of:
  - domain logic
  - data/repositories
  - state/controllers
  - presentation/widgets
- Core Sudoku logic should be testable without Flutter UI.
- Persistence should be local-first.
- Avoid premature backend design.
- Keep the architecture simple and maintainable.

## Folder strategy
- `lib/domain`: pure game entities and logic
- `lib/data`: loading/saving and repositories
- `lib/features`: user-facing screens and controllers
- `lib/core`: shared constants/services/utilities
- `lib/app`: app shell, routing, theming
- `test/`: unit and feature tests
- `assets/puzzles`: bundled puzzle sets

## Data model overview

### Puzzle
- id
- difficulty
- givens
- solution

### Cell
- row
- col
- givenValue
- userValue
- notes
- isGiven

### Game State
- selectedCell
- board
- puzzleId
- difficulty
- elapsedTime
- mistakesUsed
- maxMistakes
- noteModeEnabled
- undoStack
- isComplete
- isGameOver

## Planned milestones

## Milestone 1 — App bootstrap
- base Flutter app
- routing
- folder structure
- home page placeholder
- game page placeholder
- state management setup

## Milestone 2 — Domain entities
- SudokuCell
- SudokuBoard
- Move/action model
- GameState model
- base tests

## Milestone 3 — Core game rules
- place number
- validate against solution
- pencil note toggling
- erase
- undo
- mistake handling
- completion detection

## Milestone 4 — Playable board UI
- 9x9 grid
- selected cell highlight
- number pad
- control bar
- timer display
- mistake display
- win/loss overlay

## Milestone 5 — Puzzle loading
- asset puzzle format
- load by difficulty
- start new game flow
- avoid instant repeats

## Milestone 6 — Persistence
- save current game
- resume game
- save settings
- save stats

## Milestone 7 — Polish
- haptics
- better visuals
- settings page
- stats page
- optional score/hints

## Initial recommended dependencies
Keep this minimal at the start.

Likely early dependency:
- `flutter_riverpod`

Add persistence later only when needed:
- `shared_preferences` or another local storage option

## Suggested implementation order
1. Bootstrap app shell and routing
2. Add folder structure
3. Add domain entities
4. Add core rule logic and tests
5. Add playable board UI
6. Add puzzle loading
7. Add persistence
8. Add polish

## Success criteria for MVP
A user can:
- open the app
- choose a difficulty
- play a Sudoku puzzle
- use pencil mode
- erase
- undo
- see timer and mistakes
- lose on mistake cap
- win on completion
- close and reopen the app and resume progress