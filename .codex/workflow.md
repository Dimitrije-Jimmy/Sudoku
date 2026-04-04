# Workflow

## At the start of each session
1. Read `PROJECT_OUTLINE.md`
2. Read `TASK.md`
3. Identify:
   - current milestone
   - current active task
   - blockers
   - next unfinished subtask
4. Read only the files relevant to that task before editing

## During implementation
- Work on one task at a time
- Keep changes minimal
- Keep architecture aligned with `PROJECT_OUTLINE.md`
- If requirements conflict, prefer `TASK.md` for immediate implementation and record the conflict

## At the end of each session
Update `TASK.md` with:
- completed items
- files changed
- notes on implementation decisions
- blockers
- exact next recommended task

## If the task is too large
- break it into smaller subtasks inside `TASK.md`
- complete only one coherent slice
- avoid partial messy implementations

## If a design problem appears
- do not improvise a giant rewrite
- document the issue in `TASK.md`
- propose the minimal fix

## If resuming in a new chat
The new agent must:
- read `PROJECT_OUTLINE.md`
- read `TASK.md`
- trust completed items only if they are reflected in code
- continue from the next unchecked subtask