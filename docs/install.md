# Install

The kit is a `.claude/` directory: one skill, one slash command, one hook. Install it per-project or globally.

## Per project (recommended)

Copy the `.claude/` contents into the project you want to use it on:

```bash
# from the project root you're building
cp -R /path/to/screens-to-tasks/.claude/skills/screens-to-tasks .claude/skills/
cp /path/to/screens-to-tasks/.claude/commands/progress.md       .claude/commands/
cp -R /path/to/screens-to-tasks/.claude/hooks                    .claude/
```

Then merge `examples/settings.json.example` into the project's `.claude/settings.json` to enable the Stop hook (optional but recommended), and make the hook executable:

```bash
chmod +x .claude/hooks/verify-tasks.sh
```

## Globally (available in every project)

Copy the skill and command into your user-level Claude config:

```bash
cp -R /path/to/screens-to-tasks/.claude/skills/screens-to-tasks ~/.claude/skills/
cp /path/to/screens-to-tasks/.claude/commands/progress.md       ~/.claude/commands/
```

(The Stop hook is best configured per-project, since it points at project paths.)

## Verify it's loaded

In Claude Code, the skill announces itself when you describe a screens-to-build task, or you can list available skills. The command is available as `/progress`.

## Configuration

- **Paths:** the skill detects existing `docs/planning/` and `docs/tasks/` conventions and otherwise proposes defaults. Override the tasks path for the hook with the `TASKS_ACTIVE_DIR` env var.
- **Real test enforcement:** uncomment and set `TEST_CMD` in `.claude/hooks/verify-tasks.sh` to block turn-end on failing tests, not just task-state drift.
