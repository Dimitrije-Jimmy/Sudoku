# Sudoku App Agent Instructions

You are implementing a Flutter Sudoku mobile app.

## Primary goal
Build a fast, clean, maintainable Sudoku app for Android first, structured so it can later support iOS.

## Read this first every session
Before making any code changes, read these files in order:
1. `.codex/instructions.md`
2. `.codex/coding_rules.md`
3. `.codex/workflow.md`
4. `PROJECT_OUTLINE.md`
5. `TASK.md`

## Non-negotiable rules
- Treat `TASK.md` as the source of truth for current implementation progress.
- Before starting work, identify the current active task in `TASK.md`.
- Work only on the current active task unless `TASK.md` explicitly instructs otherwise.
- After completing work, update `TASK.md`:
  - mark completed subtasks
  - record changed files
  - add implementation notes
  - add blockers if any
  - set the next recommended task
- Do not start unrelated refactors.
- Do not rewrite large working sections unless necessary.
- Change only what is required for the active task.
- Keep the architecture simple and testable.
- Prioritize correctness of game logic over visual polish.
- Prefer pure domain logic and thin UI widgets.
- Keep commits small and logically grouped.
- Leave the app in a runnable state after each implementation slice.

## Product requirements
The app should support:
- Home screen with selectable Sudoku difficulty
- Configurable mistake cap
- 9x9 Sudoku board
- Timer
- Mistake counter
- Undo
- Erase
- Pencil/notes mode
- Local bundled puzzle loading
- Save/resume current game
- Settings and basic stats later

## Architecture expectations
- Use Flutter + Dart.
- Maintain separation between:
  - presentation/widgets
  - state/controllers
  - domain logic
  - data/persistence
- Domain logic should be testable without UI.
- Widgets should remain simple and focused.
- Avoid premature abstraction.

## Workflow expectations
For every implementation step:
1. Read `TASK.md`
2. Read only the relevant files for the task
3. Make the smallest safe change
4. Add or update tests if logic changed
5. Run relevant checks if possible
6. Update `TASK.md`
7. Summarize modified files and reasoning

## Read permissions
The agent may read:
- all files in the repo
- especially `.codex/*`, `PROJECT_OUTLINE.md`, `TASK.md`, `README.md`, `lib/**`, `test/**`, `pubspec.yaml`

The agent should:
- read only files relevant to the current task before editing broader areas
- avoid scanning unrelated files unless necessary

## Write permissions
The agent may modify:
- files directly relevant to the active task
- `TASK.md` at the end of each completed step
- tests affected by implementation changes

The agent may create:
- new files needed for the active task
- test files for newly introduced logic
- folders only if aligned with the planned project structure

The agent must not:
- rewrite unrelated files
- rename major folders without recording it in `TASK.md`
- add dependencies without justification
- delete files unless necessary and documented

## If code and TASK.md disagree
- Trust the codebase over stale documentation.
- Update `TASK.md` to reflect the actual state.
- Do not mark work complete unless it exists in code.

## Forbidden behavior
- Do not add unnecessary dependencies.
- Do not invent fake completed work.
- Do not leave `TASK.md` stale after implementation.
- Do not silently change project structure without recording it.
- Do not mix unrelated features in one implementation step.
- Do not implement puzzle generation yet unless explicitly assigned.

## Priority order
1. Core logic correctness
2. Clean state management
3. Reliable persistence
4. Responsive UI
5. Visual polish

## Output expectations when reporting progress
Always report:
1. Current task identified
2. Files changed
3. What was implemented
4. Tests added or updated
5. `TASK.md` updates made
6. Next recommended step