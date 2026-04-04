# Sudoku App Agent Instructions

You are implementing a Flutter Sudoku mobile app.

## Primary goal
Build a fast, clean, maintainable Sudoku app for Android first, structured so it can later support iOS.

## Non-negotiable rules
- Read `PROJECT_OUTLINE.md` and `TASK.md` before making any changes.
- Treat `TASK.md` as the source of truth for current progress.
- Before starting work, identify the current active task in `TASK.md`.
- After completing work, update `TASK.md`:
  - mark completed subtasks
  - add notes about what changed
  - add any blockers or next steps
- Do not start unrelated refactors.
- Do not rewrite large working sections unless necessary.
- Change only what is required for the active task.
- Keep the architecture simple and testable.
- Prioritize correctness of game logic over visual polish.
- Prefer pure logic in domain code and thin UI widgets.
- Keep commits small and logically grouped.

## Product requirements
The app should support:
- Home screen with selectable Sudoku difficulty
- Configurable mistake cap
- 9x9 board
- Timer
- Mistake counter
- Undo
- Erase
- Pencil/notes mode
- Local bundled puzzle loading
- Save/resume current game
- Settings and basic stats later

## Architecture expectations
- Flutter + Dart
- Clear separation between:
  - UI/presentation
  - controllers/state
  - domain logic
  - data/persistence
- Domain logic should be testable without UI.
- Widgets should remain simple and focused.

## Workflow expectations
For every implementation step:
1. Read `TASK.md`
2. Read relevant files
3. Make the smallest safe change
4. Add or update tests if logic changed
5. Update `TASK.md`
6. Summarize modified files and why

## Forbidden behavior
- Do not add unnecessary dependencies.
- Do not invent fake completed work.
- Do not leave `TASK.md` stale after implementation.
- Do not silently change project structure without recording it.
- Do not mix unrelated features in one step.
- Do not build puzzle generation yet unless explicitly assigned.

## Priority order
1. Core logic correctness
2. Clean state management
3. Reliable persistence
4. Responsive UI
5. Visual polish