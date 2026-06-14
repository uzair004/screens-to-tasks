# Method — detailed stage rules

Load this when running a stage and you need the full procedure. SKILL.md has the overview.

## Stage 1 — Per-screen specs (detailed)

Goal: a faithful written model of each screen, plus a list of what's ambiguous. One file per screen.

Rules:
1. **Transcribe, don't invent.** Every row in the element inventory must correspond to something actually visible in the image. If you're inferring (not seeing), mark it as an inference and push it to Open Questions.
2. **Capture data flow per element.** For each interactive element, note what it reads and what it writes. This is what later becomes endpoints/queries.
3. **Hunt for what's missing.** Designs almost never show empty/loading/error states, permissions, pagination, offline, or validation rules. Enumerate these per screen in "Not Shown" — they are the richest source of Open Questions and the usual cause of rework when skipped.
4. **Cross-screen consistency.** Note when two screens imply the same entity with different fields, or a flow references a screen you weren't given. Flag as a discrepancy for Stage 2.
5. **Incremental mode.** If implementation exists, read the relevant code first and fill the gap table: design element → what the system does today → the exact delta. A "no change" row is fine and valuable (it proves you checked).

Output: one `screens/<name>.md` per screen, each ending in numbered Open Questions.

## Stage 2 — Interactive decision-locking (detailed)

Goal: zero remaining ambiguity, every choice owned by the user.

Procedure:
1. **Aggregate.** Collect all Open Questions + discrepancies across specs into one list. De-duplicate (the same question often recurs across screens).
2. **Group by topic** (auth, data model, a given flow, formatting, etc.) so questions are answered in coherent batches, not one giant prompt.
3. **Ask via AskUserQuestion.** For each question: state it plainly, give 2–4 concrete options, put your recommendation first and label it, and explain the trade-off. Always allow "let's discuss" for anything the user wants to talk through. Never silently choose.
4. **Tier every answer.** LOCKED = settled, do not revisit. DEFAULT = sensible default, configurable later. Tiering matters: it tells future sessions what's safe to change.
5. **Write back.** Fold each answer into the affected screen specs and clear the corresponding Open Question. Record the decision (with brief rationale) in the decision log.
6. **Gate.** Stage 3 may not start while any spec has unresolved Open Questions.

## Stage 3 — Phases (detailed)

Goal: an execution order derived from dependencies, not from the order screens were drawn.

1. **Extract capabilities.** From the confirmed specs, list the distinct capabilities (auth, profile, listing, booking, payment, notifications, …). A capability usually spans several screens.
2. **Build the DAG.** Draw edges: capability A depends on B if B must exist for A to function (e.g. listing depends on the profiles it lists).
3. **Apply sequencing rules:**
   - **Foundation first** — shared infra/auth/schema before features.
   - **Producer before consumer** — build the thing that creates data before the thing that reads it.
   - **Mock before real** — build a feature against a stub/mock of an external dependency, then swap in the real integration in a later phase. Lets the flow be validated before taking on integration risk.
   - **Polish & docs last** — cross-cutting hardening and integration guides at the end.
4. **Define exit gates.** Each phase names a concrete "done" artifact — an integration doc, an API contract, a passing smoke suite. A phase isn't complete until its gate exists.
5. Output the DAG + per-phase blocks to the phases doc.

## Stage 4 — Tasks (detailed)

Goal: spec-first, independently executable units; state tracked by file location.

1. **Decompose each phase** into tasks ordered: schema/migration → scaffolding (stubs for routes/services/etc.) → feature tasks → integration/docs task (the exit gate).
2. **Spec before code.** Each task file is a complete build spec — interfaces, shapes, validation, the locked decisions that apply, acceptance criteria, and a verification step — written before implementation. The task should be executable by someone who hasn't seen the conversation.
3. **Number globally, declare edges.** Unique number across the whole project; explicit `Depends:`/`Blocks:`. Independent tasks in a phase form a "wave" that can run in parallel.
4. **State-as-filesystem.** `active/` = not-yet-done; `completed/` = done. Moving the file IS the state change. Keep a lightweight progress index if the project wants one, but the directories are the source of truth.
5. **Never rewrite history.** If a task changes materially after creation, leave it with a `> SUPERSEDED by task-NNN` banner and write a new task. Append mid-task findings to Notes rather than editing the original spec away.

## Verification note

The weakest link in honor-system planning is unverified "done." Prefer acceptance criteria that map to an automated check (a smoke script, a command with expected output). If the project supports hooks, a Stop hook that runs the check and blocks turn-end is stronger than trusting a ticked box.
