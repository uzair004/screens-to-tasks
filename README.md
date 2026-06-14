# screens-to-tasks

A Claude Code workflow kit that turns **UI design screenshots into an executable build plan** — without writing code from guesswork.

Hand Claude your Figma frames or mockups. It writes a spec for each screen, asks you about everything ambiguous (and records your answers as locked decisions), orders the work into dependency-aware phases, and breaks each phase into spec-first task files. Code comes last, from tasks — never directly from a screenshot.

```
screenshots ─▶ per-screen specs ─▶ interactive decision-locking ─▶ phases ─▶ tasks ─▶ build
```

## Why

Most spec-driven AI workflows start from a text PRD. This one starts from the **design**, because that's usually what actually exists first. The hard part of building from a design isn't writing code — it's the hundred small decisions a screenshot leaves unspecified (empty states, errors, validation, where data comes from). This kit forces those into the open and resolves them *with you* before any planning, so the downstream build has nothing to hallucinate.

## What's in the kit

| Piece | What it does |
|-------|--------------|
| **`screens-to-tasks` skill** | The four-stage pipeline: screenshots → per-screen specs → interactive decision-locking → phases → tasks. |
| **`/progress` command** | Re-derives project status from the filesystem (open vs. completed tasks, dependencies, drift) — no hand-maintained tracker to fall out of date. |
| **`verify-tasks.sh` Stop hook** | Deterministically blocks Claude from ending a turn while task state is inconsistent (or, optionally, while tests fail). Turns "verified" from a checkbox into a gate. |

## Quick start

1. Install the kit into your project (see [docs/install.md](docs/install.md)).
2. Drop your design screenshots somewhere in the repo.
3. Tell Claude: *"Spec this from these screens"* (or *"plan a build from these Figma frames"*). The skill takes over.
4. Answer the questions it asks — these become your locked decisions.
5. Review the generated phases and tasks. Build from them. Use `/progress` anytime to see where things stand.

## How it works

The full method, the reasoning behind each stage, and the artifact templates are documented in **[docs/workflow.md](docs/workflow.md)**. The skill itself lives in [`.claude/skills/screens-to-tasks/`](.claude/skills/screens-to-tasks/) — `SKILL.md` is the orchestration, `templates/` holds the spec/decision/phase/task formats, and `references/method.md` has the detailed per-stage procedure.

## Design choices worth knowing

- **It does not write production code.** The kit stops at task files. Implementation is a separate step (yours, or another agent run).
- **Ask, don't assume.** Any decision with more than one valid answer goes through an interactive question. That's the whole point.
- **State lives in the filesystem.** A task's location (`active/` vs `completed/`) is its status. The `/progress` command and the Stop hook both read from that reality rather than a separate ledger.
- **Portable.** The skill detects your project's doc conventions and otherwise proposes sensible defaults; nothing is hardcoded to a specific stack.

## License

MIT — see [LICENSE](LICENSE).
