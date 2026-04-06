# TASK.md

## Project status
Current milestone: Milestone 5 — Puzzle loading  
Current active task: TASK-005 — Load local puzzle data  
Overall status: In progress

---

## Rules for updating this file
- Update this file at the end of every implementation step.
- Mark completed checkboxes.
- Add changed files.
- Add notes and blockers.
- Set the next recommended task.
- Do not leave this file stale.
- If code and this file disagree, update this file to match the codebase.

---

## Milestones overview
- [x] Milestone 1 — App bootstrap
- [x] Milestone 2 — Domain entities
- [x] Milestone 3 — Core game rules
- [x] Milestone 4 — Playable board UI
- [ ] Milestone 5 — Puzzle loading
- [ ] Milestone 6 — Persistence
- [ ] Milestone 7 — Polish

---

## Active tasks

### TASK-001 — Create app shell and base structure
Status: Completed

#### Goal
Create the initial Flutter application structure with routing, placeholder pages, and basic state management setup.

#### Scope
- Create app-level folder structure
- Add app shell
- Add routing
- Add placeholder home and game pages
- Add initial state management setup
- Verify the app runs

#### Out of scope
- Sudoku board logic
- Puzzle loading
- Persistence
- Timer logic
- Mistake system
- Final visual polish

#### Subtasks
- [x] Create app-level folder structure
- [x] Add `main.dart` app bootstrap
- [x] Add `app.dart`
- [x] Add routing
- [x] Add home page placeholder
- [x] Add game page placeholder
- [x] Add initial state management setup
- [x] Verify app runs

#### Files expected
- `lib/main.dart`
- `lib/app/app.dart`
- `lib/app/router.dart`
- `lib/features/home/presentation/home_page.dart`
- `lib/features/game/presentation/game_page.dart`

#### Acceptance criteria
- [x] App launches successfully
- [x] Home page loads
- [x] Navigation to game page works
- [x] Folder structure matches project outline

#### Implementation notes
- Keep placeholders simple.
- Use minimal dependencies.
- Do not implement Sudoku logic yet.
- This slice adds tracked placeholder files so empty directories are preserved in version control.
- `lib/main.dart` now provides a minimal bootstrap entrypoint and removes the generated counter sample.
- `lib/app/app.dart` now owns the app shell while `lib/main.dart` remains a thin entrypoint.
- Added `lib/app/router.dart` for named-route navigation between the home and game placeholders.
- Added `lib/app/app_state.dart` as the initial shared state setup using `ChangeNotifier`.
- Added placeholder home and game pages wired to shared state with difficulty selection.
- Verified the bootstrap flow with `flutter analyze`, `flutter test`, `flutter build windows`, and `flutter build apk --debug`.
- Repaired a broken local Android SDK CMake layout so the Android debug build could complete successfully.

#### Test plan
- [x] App launches without build errors
- [x] Basic navigation works

#### Changed files
- `.codex/TASK.md`
- `assets/puzzles/.gitkeep`
- `lib/app/.gitkeep`
- `lib/core/.gitkeep`
- `lib/data/.gitkeep`
- `lib/domain/.gitkeep`
- `lib/features/game/presentation/.gitkeep`
- `lib/features/home/presentation/.gitkeep`
- `lib/app/app.dart`
- `lib/app/app_state.dart`
- `lib/app/router.dart`
- `lib/core/game_difficulty.dart`
- `lib/features/game/presentation/game_page.dart`
- `lib/features/home/presentation/home_page.dart`
- `lib/main.dart`
- `test/app/app_state_test.dart`
- `test/widget_test.dart`

#### Blockers
- None

---

## Upcoming tasks

### TASK-002 — Add domain entities
Status: Completed

#### Goal
Create the foundational Sudoku domain entities and base tests.

#### Scope
- Add `SudokuCell`
- Add `SudokuBoard`
- Add `Move`
- Add a base `GameState` representation
- Add initial unit tests

#### Out of scope
- Final controller behavior
- UI rendering
- Puzzle persistence

#### Acceptance criteria
- [x] Domain entities exist
- [x] Basic board representation works
- [x] Tests cover basic entity behavior

#### Implementation notes
- Added immutable domain models for `SudokuCell`, `SudokuBoard`, `Move`, `BoardPosition`, and `GameState`.
- Kept the domain layer pure Dart with validation, value equality, and copy helpers for the next game-rule task.
- Reused the shared `GameDifficulty` enum for the initial `GameState` representation to avoid unnecessary duplication.
- Verified the new entities with `flutter analyze` and `flutter test`.

#### Changed files
- `.codex/TASK.md`
- `lib/domain/board_position.dart`
- `lib/domain/game_state.dart`
- `lib/domain/move.dart`
- `lib/domain/sudoku_board.dart`
- `lib/domain/sudoku_cell.dart`
- `test/domain/game_state_test.dart`
- `test/domain/move_test.dart`
- `test/domain/sudoku_board_test.dart`
- `test/domain/sudoku_cell_test.dart`

#### Blockers
- None

---

### TASK-003 — Implement core game rules
Status: Completed

#### Goal
Implement move placement, note toggling, erase, undo, mistake handling, and completion checks.

#### Acceptance criteria
- [x] User value placement works
- [x] Note toggling works
- [x] Givens cannot be edited
- [x] Undo works
- [x] Mistakes increment only on official wrong placements
- [x] Completion is detected correctly

#### Implementation notes
- Added a pure domain `SudokuGameEngine` that applies placements, note toggles, erase, note-mode toggling, selection changes, and undo by returning new `GameState` instances.
- Extended `GameState` with an optional canonical solution board so correctness, mistakes, and completion are validated against puzzle data instead of UI state.
- Extended `Move` with `mistakeDelta` so undo cleanly reverts both board changes and counted mistakes.
- Kept wrong placements on the board, counted mistakes only for changed wrong value placements, and prevented edits to given cells.
- Marked the game complete when the board matches the canonical solution and marked the game over on completion or when the mistake cap is reached.
- Normalized `SudokuBoard` storage to row-major order so coordinate-based lookup remains correct even if a board is constructed from unsorted cells.
- Verified the rule layer with `flutter analyze` and `flutter test`.

#### Changed files
- `.codex/TASK.md`
- `lib/domain/game_state.dart`
- `lib/domain/move.dart`
- `lib/domain/sudoku_board.dart`
- `lib/domain/sudoku_game_engine.dart`
- `test/domain/game_state_test.dart`
- `test/domain/sudoku_game_engine_test.dart`

#### Blockers
- None

---

### TASK-004 — Build playable board UI
Status: Completed

#### Goal
Render the Sudoku board and connect it to controls.

#### Acceptance criteria
- [x] 9x9 board renders
- [x] Cell selection works
- [x] Number pad works
- [x] Pencil toggle works
- [x] Undo and erase controls work
- [x] Timer and mistakes display

#### Implementation notes
- Added a `GameSessionController` to bridge the existing domain engine into the UI and keep timer, selection, and interaction state out of widgets.
- Added a playable in-memory demo puzzle session so the board UI can be exercised before asset-backed puzzle loading is implemented in TASK-005.
- Replaced the placeholder game page with a real board screen that shows timer, mistakes, selected cell, control state, and end-state banners.
- Added reusable board and control widgets with board-cell, number-pad, pencil, undo, and erase interactions wired to the domain engine.
- Made the game screen responsive so wider layouts place the board and controls side by side while narrower layouts stack them vertically.
- Verified the UI flow with `flutter analyze`, `flutter test`, and `flutter build apk --debug`.

#### Changed files
- `.codex/TASK.md`
- `lib/app/app_state.dart`
- `lib/app/router.dart`
- `lib/features/game/application/game_session_controller.dart`
- `lib/features/game/presentation/game_page.dart`
- `lib/features/game/presentation/widgets/game_controls.dart`
- `lib/features/game/presentation/widgets/sudoku_board_view.dart`
- `test/app/app_state_test.dart`
- `test/widget_test.dart`

#### Blockers
- None

---

### TASK-004A — Refine gameplay UI and interaction model
Status: Completed

#### Goal
Upgrade the start menu and in-game interaction layout so the app feels ergonomic, readable, and closer to a polished daily-use Sudoku app.

#### Scope
- Redesign the start menu around:
  - continue current game if one exists
  - start new game flow
  - difficulty selection for new games
- Improve in-game bottom controls for one-handed phone use
- Improve number highlighting behavior
- Add remaining-count indicators to number buttons
- Hide completed numbers from the number pad
- Adjust color usage so blue is used instead of green for success/positive emphasis
- Prepare optional invalid-note restriction behavior as part of the game UI/controller flow if already feasible without major architecture churn

#### Out of scope
- Full settings screen unless already required for the invalid-note toggle
- Full stats screen
- Haptics
- Animations/polish transitions
- Hint system
- Daily challenge
- Major theme system redesign

#### UX requirements

##### Start menu
- If an in-progress game exists:
  - show a clean preview card for the current game
  - display relevant info such as difficulty, elapsed time, and mistakes if available
  - show a clear **Continue** action
  - show a **Start New Game** action below it
- If no in-progress game exists:
  - show only **Start New Game**
- Pressing **Start New Game** should open a bottom sheet / slide-up menu for difficulty selection
- Difficulty options should be direct and clear, such as:
  - Start Easy Game
  - Start Medium Game
  - Start Hard Game
  - Start Expert Game
- The menu should look minimal and clean, not like a temporary placeholder

##### In-game controls
- Primary interactive buttons must be positioned at the bottom of the screen for thumb reach
- Number buttons must appear in a single horizontal row
- Number buttons must be visually square
- The bottom control area should remain readable on a phone without feeling cramped

##### Number highlighting behavior
- When a number is selected for placement:
  - highlight all placed occurrences of that number on the board
  - highlight all notes containing that number on the board
  - the currently selected input should have the strongest emphasis
- Highlighting must remain visually consistent and not obscure readability

##### Notes behavior
- Add support for optional invalid-note restriction:
  - when enabled, prevent adding a note that is impossible due to row/column/box constraints
- If the toggle is not yet implemented in settings, structure the implementation so it can be toggled later cleanly
- Invalid-note blocking behavior should be predictable and easy to extend with feedback later

##### Number availability behavior
- If all 9 instances of a number are already officially placed on the board, remove that number from the available number pad
- Number pad should only show numbers still available for placement

##### Remaining-count indicators
- Each number button should show:
  - the number itself as the primary label
  - a much smaller remaining-count indicator underneath
- Remaining count means:
  - `9 - number of officially placed instances currently on the board`
- Notes do not affect the remaining count
- Example:
  - if five 7s are officially placed, the button should show `4` remaining

##### Color adjustment
- Any success/positive/confirmation color usage that is currently green should be changed to blue
- Maintain the current overall visual direction otherwise unless needed for consistency

#### Subtasks
- [x] Redesign home/start menu layout
- [x] Add current-game preview card UI for continue flow
- [x] Add conditional rendering for “Continue” vs “Start New Game only”
- [x] Add bottom-sheet difficulty picker for starting a new game
- [x] Move gameplay controls to the bottom of the screen
- [x] Render number buttons in one horizontal row
- [x] Make number buttons square
- [x] Implement selected-number highlighting for officially placed values
- [x] Implement selected-number highlighting for notes containing that value
- [x] Ensure selected source/input has the strongest visual emphasis
- [x] Compute official placed-count per digit
- [x] Show remaining-count indicator beneath each number button
- [x] Hide numbers from the pad once all 9 official placements exist
- [x] Replace green positive emphasis with blue where applicable
- [x] Add or prepare optional invalid-note restriction logic without causing a large refactor
- [x] Verify layout remains usable on a phone-sized screen

#### Files likely to change
- `lib/features/home/presentation/home_page.dart`
- `lib/features/home/presentation/widgets/...`
- `lib/features/game/presentation/game_page.dart`
- `lib/features/game/presentation/widgets/number_pad.dart`
- `lib/features/game/presentation/widgets/action_bar.dart`
- `lib/features/game/presentation/widgets/sudoku_grid.dart`
- `lib/features/game/presentation/widgets/sudoku_cell_widget.dart`
- `lib/features/game/controller/game_controller.dart`
- `lib/features/home/controller/home_controller.dart`
- `lib/app/theme/app_theme.dart`
- `lib/core/...` if shared UI constants are needed
- related tests under `test/features/...` and `test/domain/...`

#### Acceptance criteria
- [x] Start screen shows a clean continue flow when a saved game exists
- [x] Start screen shows only Start New Game when no saved game exists
- [x] Starting a new game opens a difficulty picker from the bottom
- [x] In-game number controls are bottom-aligned and thumb-friendly
- [x] Number buttons are shown in one row
- [x] Number buttons are visually square
- [x] Selecting a number highlights matching placed values on the board
- [x] Selecting a number highlights matching notes on the board
- [x] The actively selected source/input is visually emphasized more strongly than other matches
- [x] Number buttons display a smaller remaining-count indicator
- [x] Completed digits disappear from the available number row
- [x] Remaining counts are based only on official placements, not notes
- [x] Green success-style accents that conflict with the desired palette are replaced by blue
- [x] Optional invalid-note restriction is either implemented or cleanly prepared behind a simple flag without breaking current note behavior
- [x] App remains runnable and interaction behavior is consistent

#### Implementation notes
- Treat this as a core interaction refinement task, not late-stage cosmetic polish
- Keep the current architecture intact; avoid broad rewrites
- Prefer extracting small presentational widgets rather than bloating existing files
- If the invalid-note toggle is not yet part of settings, use a temporary controller/config flag and note it for a later settings task
- “Official placements” means givens + correct/current entered values occupying cells, not notes
- If hiding completed numbers makes layout awkward, preserve row structure cleanly rather than shifting into a messy layout
- Refined the home screen into a conditional continue/start-new flow with a current-game preview card showing difficulty, time, and mistakes.
- Added a bottom-sheet difficulty picker so starting a new game stays compact and phone-friendly.
- Reworked the game layout so narrow screens keep the control tray at the bottom while wider screens retain a side-panel arrangement.
- Added a square single-row number pad with remaining-count indicators and hidden completed digits, while preserving row structure.
- Added placed-value and note highlighting for the selected input digit, with stronger active emphasis and blue accents replacing green-positive emphasis.
- Extended `GameSessionController` with selected-input state, remaining-count helpers, optional invalid-note restriction, and number-first cell entry support.
- Verified the refinement pass with `flutter analyze`, `flutter test`, and `flutter build apk --debug`.

#### Test plan
- [x] Test home screen continue/start-new conditional rendering logic
- [x] Test difficulty picker open behavior
- [x] Test selected-number highlighting state calculation
- [x] Test note-match highlighting state calculation
- [x] Test remaining-count calculation per digit
- [x] Test completed digits are removed from number availability
- [x] Test invalid-note restriction behavior if implemented in this task
- [x] Verify app builds and runs after layout changes

#### Changed files
- `.codex/TASK.md`
- `lib/app/app.dart`
- `lib/app/app_state.dart`
- `lib/app/router.dart`
- `lib/features/game/application/game_session_controller.dart`
- `lib/features/game/presentation/game_page.dart`
- `lib/features/game/presentation/widgets/game_controls.dart`
- `lib/features/game/presentation/widgets/number_pad.dart`
- `lib/features/game/presentation/widgets/sudoku_board_view.dart`
- `lib/features/home/presentation/home_page.dart`
- `lib/features/home/presentation/widgets/current_game_card.dart`
- `lib/features/home/presentation/widgets/difficulty_picker_sheet.dart`
- `test/app/app_state_test.dart`
- `test/features/game/application/game_session_controller_test.dart`
- `test/widget_test.dart`

#### Blockers
- None

#### Completion notes
- Completed as an inserted refinement task while keeping Milestone 5 and `TASK-005` as the next main implementation target.
- Invalid-note restriction now exists behind a controller flag and can be surfaced later through settings without another controller refactor.

---

### TASK-005 — Load local puzzle data
Status: Not started

#### Goal
Load bundled local puzzle assets by difficulty.

#### Acceptance criteria
- [ ] Puzzle JSON format defined
- [ ] Easy/Medium/Hard/Expert can be selected
- [ ] Starting a game loads a valid puzzle

---

### TASK-006 — Add persistence
Status: Not started

#### Goal
Save and resume the current game and app settings.

#### Acceptance criteria
- [ ] Current game can be resumed
- [ ] Settings persist
- [ ] Basic stats persist

---

### TASK-007 — Add polish
Status: Not started

#### Goal
Improve visuals and quality-of-life behavior.

#### Acceptance criteria
- [ ] Haptics added
- [ ] Settings page added
- [ ] Stats page added
- [ ] Basic polish complete

---

## Completed tasks

- TASK-004A — Refine gameplay UI and interaction model

- TASK-001 — Create app shell and base structure
- TASK-002 — Add domain entities
- TASK-003 — Implement core game rules
- TASK-004 — Build playable board UI

---

## Implementation log

### 2026-04-04
- Flutter, Dart, and Android SDK setup completed.
- Initial project planning completed.
- Repo control documents planned:
  - `.codex/*`
  - `PROJECT_OUTLINE.md`
  - `TASK.md`
- Added the base directory layout under `lib/` plus `assets/puzzles/`.
- Replaced the generated Flutter counter sample with a minimal bootstrap entrypoint and matching smoke test.
- Moved the app widget into `lib/app/app.dart` and kept `main.dart` as a thin bootstrap entrypoint.
- Completed TASK-001 with routing, placeholder home/game screens, initial shared app state, and passing launch/navigation verification.
- Repaired the local Android SDK CMake layout from the existing backup install so `flutter build apk --debug` could succeed.
- Completed TASK-002 with validated domain entities for cells, boards, moves, positions, and base game state plus unit tests.
- Completed TASK-003 with a pure domain rule engine covering placement, notes, erase, undo, mistake counting, and completion detection.
- Completed TASK-004 with a playable board screen, responsive controls, timer/mistake display, and widget-tested UI interactions.

### 2026-04-06
- Completed TASK-004A with a refined home continue/start-new flow, bottom-sheet difficulty picker, and phone-friendly gameplay controls.
- Added selected-number highlighting for placed values and notes, remaining-count indicators, hidden completed digits, and blue-positive emphasis.
- Prepared optional invalid-note restriction behind a controller flag and verified the refinement pass with `flutter analyze`, `flutter test`, and `flutter build apk --debug`.

---

## Blockers summary
- None currently.

---

## Next recommended task
TASK-005 — Load local puzzle data
