# Workflow

## Start-of-session workflow
Before making any changes:
1. Read `.codex/instructions.md`
2. Read `.codex/coding_rules.md`
3. Read `.codex/workflow.md`
4. Read `PROJECT_OUTLINE.md`
5. Read `TASK.md`

Then identify:
- current milestone
- current active task
- blockers
- next incomplete subtask

## During implementation
- Work on one task at a time.
- Keep changes minimal.
- Keep architecture aligned with `PROJECT_OUTLINE.md`.
- Read only the files relevant to the current task before editing.
- If requirements conflict, prefer `TASK.md` for the current implementation step and document the conflict.
- Keep the repo in a runnable state.

## End-of-session workflow
Before finishing:
- update `TASK.md`
- mark completed subtasks
- record changed files
- add implementation notes
- add blockers if any
- set the next recommended task

Then report:
1. current task
2. files changed
3. implementation summary
4. tests added/updated
5. `TASK.md` updates
6. next recommended step

## If the task is too large
- Break it into smaller subtasks inside `TASK.md`.
- Complete only one coherent slice.
- Avoid partial messy implementations that leave the app in a broken state.

## If a design problem appears
- Do not improvise a giant rewrite.
- Document the issue in `TASK.md`.
- Propose the minimal fix.
- Prefer incremental improvement over structural churn.

## If code and docs disagree
- Treat the codebase as the source of truth.
- Update `TASK.md` to match actual implementation state.
- Do not claim work is done unless it exists in code.

## If resuming in a new chat
The new agent must:
- read the required files again
- verify progress recorded in `TASK.md` against the codebase
- continue from the next unchecked subtask
- update `TASK.md` again before finishing

## Recommended execution style
- Vertical slices over giant unfinished systems
- Logic first, polish later
- Testable domain code before complex UI
- Small safe commits