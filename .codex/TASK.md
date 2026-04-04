# TASK.md

## Project status
Current milestone: Milestone 2 — Domain entities  
Current active task: TASK-002 — Add domain entities  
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
- [ ] Milestone 2 — Domain entities
- [ ] Milestone 3 — Core game rules
- [ ] Milestone 4 — Playable board UI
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
Status: Not started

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
- [ ] Domain entities exist
- [ ] Basic board representation works
- [ ] Tests cover basic entity behavior

---

### TASK-003 — Implement core game rules
Status: Not started

#### Goal
Implement move placement, note toggling, erase, undo, mistake handling, and completion checks.

#### Acceptance criteria
- [ ] User value placement works
- [ ] Note toggling works
- [ ] Givens cannot be edited
- [ ] Undo works
- [ ] Mistakes increment only on official wrong placements
- [ ] Completion is detected correctly

---

### TASK-004 — Build playable board UI
Status: Not started

#### Goal
Render the Sudoku board and connect it to controls.

#### Acceptance criteria
- [ ] 9x9 board renders
- [ ] Cell selection works
- [ ] Number pad works
- [ ] Pencil toggle works
- [ ] Undo and erase controls work
- [ ] Timer and mistakes display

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

- TASK-001 — Create app shell and base structure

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

---

## Blockers summary
- None currently.

---

## Next recommended task
TASK-002 — Add domain entities
