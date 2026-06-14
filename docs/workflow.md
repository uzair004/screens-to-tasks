# The workflow

A method for going from **UI design screenshots** to a **built product** with no guesswork in between. The core belief: a screenshot is not a spec, and code should never be written directly from one. Every screen is first turned into a written, confirmed spec; only then is it phased, broken into tasks, and built.

It runs in four stages. Stages 1–2 are the distinctive part — turning images into *confirmed, unambiguous* specs before any planning. Stages 3–4 are disciplined planning that most spec-driven systems share.

```
screenshots ──▶ per-screen specs ──▶ interactive decision-locking ──▶ phases ──▶ tasks ──▶ (build)
   Stage 1          Stage 1                  Stage 2                   Stage 3   Stage 4
```

## Stage 1 — Per-screen specs

Each screen image becomes one spec file: a faithful inventory of every visible element, the data each element reads/writes, navigation in and out, and — most importantly — **what the design does not show** (empty/loading/error states, permissions, validation, edge cases). That "not shown" list is where rework usually hides. Ambiguities are *recorded*, not resolved, as Open Questions.

If a codebase already exists and the screens are a redesign, the spec instead carries a **gap table**: `Design Element | Current Behavior | Gap`. Same stage, incremental flavor.

## Stage 2 — Interactive decision-locking

Every Open Question and cross-screen discrepancy is resolved **with the user**, in batched questions with a recommended option and its trade-off — never silently assumed. Each answer is recorded as a numbered decision, tiered:

- **LOCKED** — settled; not revisited without explicit instruction.
- **DEFAULT** — a sensible default that may change later.

Answers are folded back into the specs. A spec with open questions can't advance.

## Stage 3 — Phases

Capabilities (which span multiple screens) are ordered as a **dependency DAG**, not by screen order. Rules: foundation first, producer before consumer, **mock before real** (build against a stub, integrate the real external dependency in a later phase), polish and docs last. Each phase has an **exit gate** — a concrete deliverable that defines "done."

## Stage 4 — Tasks

Each phase becomes spec-first task files: full build specs (interfaces, shapes, validation, applicable locked decisions, acceptance criteria, verification) written before code. Ordering inside a phase: schema/migration → scaffolding → feature waves (independent tasks run in parallel) → integration/docs task (the exit gate).

**State-as-filesystem:** a task in `active/` is open; moving it to `completed/` *is* the state change. Don't rewrite history — supersede a changed task with a banner and a new task.

## Why this shape

- **Images → written specs** removes the single biggest source of agent hallucination: inventing what a screen "probably" needs.
- **Decision-locking before planning** means phases and tasks are built on settled ground, not assumptions that unravel mid-build.
- **Dependency phasing + mock-before-real** lets a flow be validated end-to-end before taking on integration risk.
- **State-as-filesystem + a re-deriving `/progress` command** means status is computed from reality, not a tracker someone forgot to update.
- **A Stop hook** turns "verified" from an honor-system checkbox into a deterministic gate.
