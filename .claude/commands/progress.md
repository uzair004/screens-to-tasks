# Progress

Re-derive project status from the filesystem (not from a hand-maintained tracker) and summarize current state.

## Instructions

1. Read the phases doc if present (`docs/planning/phases.md` or the project's configured location).
2. List `docs/tasks/active/` (or the configured tasks path) — these are open tasks.
3. List `docs/tasks/completed/` — these are finished tasks.
4. Open each active task file and read its `Status`, `Depends:`, and `Blocks:` lines.
5. Flag drift: any task in `active/` whose `Status:` is `Done` (it should have moved to `completed/`), and any task whose dependencies aren't all in `completed/` but is marked `In Progress`.
6. Summarize as below. Recommend the next action from the dependency graph (the unblocked task with the most dependents, or the next task in the current phase).

## Output Format

```
## Project Status

**Current phase:** <name> (<n>/<total> phases)
**Tasks:** <completed count> done · <active count> open

### Active
- task-XXX — <title> — <status>

### Recently completed
- task-XXX — <title>

### Drift / blockers
- <anything inconsistent, or "none">

### Next action
<the unblocked task to pick up, and why>
```

## Files to read

- phases doc (configured location)
- tasks `active/*.md`
- tasks `completed/*.md` (titles only)
