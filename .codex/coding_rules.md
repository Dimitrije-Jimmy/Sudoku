# Coding Rules

## General principles
- Keep code readable and boring.
- Prefer explicit names over clever code.
- Prefer small focused files.
- Prefer composition over giant classes.
- Avoid premature abstraction.
- Change only what is necessary.
- Preserve existing working behavior unless the task requires changing it.

## Flutter / Dart rules
- Use null safety correctly.
- Keep widgets small and focused.
- Keep business logic out of widget build methods.
- Prefer stateless widgets where practical.
- Controllers/providers manage interaction and state.
- Domain logic must not depend on Flutter UI classes.
- Avoid deeply nested widget trees when a smaller widget extraction would help readability.
- Avoid giant files when a split clearly improves clarity.

## State management rules
- Keep state minimal and predictable.
- Prefer explicit state transitions.
- Avoid hidden mutable shared state.
- Keep state serializable where practical.
- Undoable actions should be represented clearly and consistently.

## Architecture rules
- `lib/domain` should contain pure entities and core game logic.
- `lib/data` should handle loading, saving, repositories, and persistence.
- `lib/features` should contain presentation and task-specific controllers.
- `lib/core` should contain shared constants, utilities, and app-wide services.
- Do not let presentation code own Sudoku game rules.

## Sudoku-specific rules
- Givens are never editable.
- Notes/pencil mode must not count as official entries.
- Mistakes only apply to actual value placements, not notes.
- Validation must use the canonical puzzle solution.
- Completion checking must be deterministic.
- Undo must cleanly revert the last action.
- Erase must behave consistently for note mode and value mode according to the active game rules.
- Selected cell state must never permit editing a given cell.
- Puzzle difficulty should come from puzzle data, not guessed from clue count at runtime.

## Testing rules
- Add tests for domain logic changes.
- Test move validation.
- Test note toggling.
- Test erase behavior.
- Test undo behavior.
- Test completion detection.
- Test mistake counting behavior.
- Prefer unit tests for logic before widget tests for visuals.
- Do not skip tests for core logic if the task changes behavior.

## Dependency rules
- Add a package only if clearly justified.
- Document why a new dependency is added.
- Prefer Flutter SDK capabilities before adding packages.
- Do not add multiple packages that solve overlapping problems.
- Keep the dependency footprint small.

## File modification rules
- Do not touch unrelated files.
- Preserve style consistency with surrounding code.
- If a file grows too large, split it only when useful and record that in `TASK.md`.
- Avoid broad renames unless necessary.

## Documentation rules
- Keep `TASK.md` current.
- Update `PROJECT_OUTLINE.md` only if architecture or roadmap meaningfully changes.
- Record assumptions or compromises in `TASK.md`.

## Commit rules
- One task slice per commit.
- Commit only when the app is in a runnable state.
- Prefer commit message formats like:
  - `bootstrap: add app shell and routing`
  - `domain: add sudoku cell and board models`
  - `game: implement note mode and erase`
  - `data: load puzzles from assets`

## Output rules for the agent
When reporting progress:
- list files changed
- state what was done
- state whether tests were added or updated
- state what remains next
- mention any blockers or assumptions