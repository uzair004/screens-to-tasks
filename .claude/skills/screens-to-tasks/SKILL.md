---
name: screens-to-tasks
description: Turn UI design screenshots (Figma frames, mockups, exported images) into an executable build plan WITHOUT writing code yet. Use when the user hands over screen images and wants a backend/app built or scoped from them, or asks to "spec this from the designs", "build from these screens", "plan from Figma", or break a design into phases and tasks. Drives the full pipeline: per-screen specs → interactive decision-locking → dependency-ordered phases → spec-first task files.
---

# Screens → Tasks

A four-stage pipeline that converts **design screenshots** into a **confirmed, unambiguous, executable plan**. The defining principle: **resolve every ambiguity with the user BEFORE any phasing or coding.** Images become written specs, specs become locked decisions, decisions become phases, phases become tasks. Code comes after, from tasks — never from a screenshot directly.

This skill does NOT write production code. It stops at task files. A separate execution step (or the user) implements the tasks.

## When to use vs. not

- **Use** when the input is one or more screen images and the goal is to scope/plan/build from them.
- **Incremental variant**: if a backend/app already exists and the screens are a redesign, Stage 1 produces a *gap table* per screen (`Design Element | Current Behavior | Gap`) instead of a from-scratch inventory. Everything else is identical.
- **Don't use** for pure text/PRD intake (no designs), or for executing already-written tasks.

## Stage 0 — Setup (paths & mode)

Establish where artifacts go. Detect existing conventions first (look for `docs/planning/`, `docs/tasks/`, a `.claude/` dir); if found, match them. Otherwise propose defaults and confirm in one AskUserQuestion:

- Per-screen specs → `<planning>/screens/<screen-name>.md`
- Decision log → `<planning>/decisions.md`
- Phases → `<planning>/phases.md`
- Tasks → `<tasks>/active/` and `<tasks>/completed/`

Defaults: `<planning>` = `docs/planning/`, `<tasks>` = `docs/tasks/`. Determine **mode**: greenfield (no existing implementation) vs incremental (diff against existing code). In incremental mode, read the relevant existing code/API before Stage 1 so the gap column is accurate.

## Stage 1 — Per-screen spec files

For **each** screen image, write one spec file. Read the image carefully and transcribe what is actually there — do not invent. Template: `templates/screen-spec.md`. Each file captures: every visible element, its apparent behavior, the data it displays or submits, navigation in/out, and — critically — **what is NOT shown** (empty states, error states, loading, edge cases the design omits). The "not shown" list is the raw material for Stage 2.

Do not resolve ambiguities here. **Record them.** Each spec ends with an `## Open Questions` list.

Full method and rules: `references/method.md` (Stage 1 section).

## Stage 2 — Interactive decision-locking

Collect every Open Question across all specs plus every discrepancy you noticed (designs that contradict each other, fields with no obvious source, flows with missing steps). Group them and resolve **interactively via AskUserQuestion** — batched by topic, with your recommendation as the first option and rationale stated. Never assume; never silently pick.

Record each resolution in the decision log (`templates/decision-log.md`) as a numbered row, tiered:
- **LOCKED** — settled, must not be revisited without explicit instruction.
- **DEFAULT** — a configurable choice with a sensible default; may change later.

After locking, fold the answers back into the affected screen specs so each spec is self-contained and unambiguous. A spec with remaining Open Questions is not ready for Stage 3.

Full method: `references/method.md` (Stage 2 section).

## Stage 3 — Phases

Derive the capabilities implied by the confirmed specs, then order them as a **dependency DAG**, not by screen order. Apply the sequencing rules in `references/method.md` (Stage 3): foundation first, producer-before-consumer, **mock-before-real** (build against a stub before integrating an external dependency), polish/docs last. Each phase declares a goal, its dependencies, the screens/capabilities it delivers, and an **exit gate** (the concrete deliverable that means "done" — e.g. an integration doc or API contract). Output to the phases doc using `templates/phases.md`.

## Stage 4 — Tasks per phase

Break each phase into **spec-first task files** — full build specs written before any code. Template: `templates/task.md`. Each task: globally unique number, status, phase, explicit `Depends:`/`Blocks:`, a layer checklist, concrete interfaces (function signatures, request/response shapes), acceptance criteria, and a verification checklist. Within a phase, order tasks: schema/migration → scaffolding → feature waves (independent tasks can run in parallel) → an integration/docs task as the phase exit gate.

**State-as-filesystem**: a task's location encodes its state. New tasks go in `<tasks>/active/`; on completion they move to `<tasks>/completed/`. Don't rewrite history — supersede a changed task with a banner (`> SUPERSEDED by task-NNN`) and a new task rather than editing the old one.

## Operating rules (all stages)

- **Ask, don't assume.** Any decision with multiple valid answers goes through AskUserQuestion. This is the whole point of the skill.
- **One screen = one spec file.** Keep specs self-contained.
- **No code in this skill.** Output is specs, decisions, phases, tasks.
- **Confirm before advancing a stage.** Don't jump from specs to phases, or phases to tasks, without the user confirming the prior stage.
- **Keep durable context lean.** Locked decisions and stable facts can be distilled into the project's `CLAUDE.md`; the working planning docs stay as files (and typically out of git if the project treats planning as internal).
