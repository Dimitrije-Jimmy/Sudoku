# Coding Rules

## General principles
- Keep code readable and boring.
- Prefer explicit names over clever code.
- Prefer small focused files.
- Prefer composition over giant classes.
- Avoid premature abstraction.

## Flutter/Dart rules
- Use null safety correctly.
- Keep widgets small and focused.
- Keep business logic out of widget build methods.
- Prefer stateless widgets where possible.
- Controllers/providers manage interaction and state.
- Domain logic must not depend on Flutter UI classes.

## State management rules
- Keep state minimal and serializable where practical.
- Avoid hidden mutable shared state.
- Make updates predictable.
- Undoable actions should be represented clearly.

## Sudoku-specific rules
- Givens are never editable.
- Notes/pencil mode must not count as official entries.
- Mistakes only apply to actual value placements, not notes.
- Validation must use the canonical puzzle solution.
- Completion checking must be deterministic.
- Undo must cleanly revert the last action.

## Testing rules
- Add tests for domain logic changes.
- Test move validation.
- Test note toggling.
- Test erase behavior.
- Test undo behavior.
- Test completion detection.
- Test mistake counting behavior.

## Dependency rules
- Add a package only if clearly justified.
- Document why a new dependency is added.
- Prefer Flutter SDK capabilities before adding packages.

## File modification rules
- Do not touch unrelated files.
- Preserve style consistency with the surrounding code.
- If a file grows too large, split it only when useful and record that in `TASK.md`.

## Output rules for the agent
When reporting progress:
- list files changed
- state what was done
- state whether tests were added/updated
- state what remains next