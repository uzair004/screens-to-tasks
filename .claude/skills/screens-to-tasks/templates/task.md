# Task <NNN>: <Title>

**Phase:** <N> — <name>
**Status:** Not Started | In Progress | Blocked | Done
**Depends:** task-<NNN>, ...   **Blocks:** task-<NNN>, ...

> If this task is later replaced, add: `> SUPERSEDED by task-<NNN>` and leave the rest intact.

## Description

What this delivers and why. Reference the screen spec(s) it implements.

## Build spec (write before coding)

- **Layer checklist:** the files/layers to touch in order (e.g. schema → service → route)
  - [ ] <layer>: <what>
- **Interfaces:** concrete signatures and request/response shapes
  ```
  functionName(args) -> returns
  REQUEST  { ... }
  RESPONSE { ... }
  ```
- **Validation / business rules:** explicit, including the locked decisions that apply.

## Acceptance criteria

- [ ] <observable, testable assertion>
- [ ] ...

## Verification

How completion is proven (the stronger the better — prefer an automated check over a manual one):
- [ ] <smoke test / script / command and expected result>

## Notes

Edge cases, gotchas, decisions made mid-task (append, don't rewrite).
