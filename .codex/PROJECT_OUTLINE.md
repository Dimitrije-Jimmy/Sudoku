# Sudoku App Project Outline

## Goal
Build a fast, polished Sudoku mobile app in Flutter with no ads, focused on responsive gameplay and core standard Sudoku features.

## Platform target
- Primary: Android
- Secondary later: iOS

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

## Architectural principles
- Flutter + Dart
- Separation of:
  - domain logic
  - data/repositories
  - state/controllers
  - presentation/widgets
- Core Sudoku logic should be testable without Flutter UI
- Persistence should be local-first
- Avoid premature backend design

## Folder strategy
- `lib/domain`: pure game entities and logic
- `lib/data`: loading/saving and repositories
- `lib/features`: user-facing screens and controllers
- `lib/core`: shared constants/services/utilities
- `test/`: unit and integration-style tests for logic/controllers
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

## Out of scope for now
- online accounts
- cloud sync
- multiplayer
- puzzle generation in-app
- monetization/ads