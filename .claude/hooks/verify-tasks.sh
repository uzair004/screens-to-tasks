#!/usr/bin/env bash
# Stop hook: enforce task-state integrity before Claude ends its turn.
#
# The planning workflow uses "state-as-filesystem": a task in active/ is open,
# a task in completed/ is done. The honor-system weakness is a task getting marked
# `Status: Done` in-file but left in active/. This hook makes that drift a hard block.
#
# Exit 0 = allow turn to end. Exit 2 = block, with reason on stderr (Claude must fix).
#
# Wire it in .claude/settings.json — see examples/settings.json.example.
# To enforce real tests instead/as-well, replace the TEST_CMD block at the bottom.

set -euo pipefail

TASKS_ACTIVE="${TASKS_ACTIVE_DIR:-docs/tasks/active}"

problems=()

if [ -d "$TASKS_ACTIVE" ]; then
  while IFS= read -r -d '' f; do
    if grep -qiE '^\*\*Status:\*\*[[:space:]]*Done' "$f" || grep -qiE '^Status:[[:space:]]*Done' "$f"; then
      problems+=("$f is marked Done but still in $TASKS_ACTIVE/ — move it to completed/")
    fi
  done < <(find "$TASKS_ACTIVE" -name '*.md' -print0 2>/dev/null)
fi

# --- Optional: run the project's verification command here ---
# TEST_CMD="npm test --silent"
# if ! $TEST_CMD >/tmp/verify-tasks.log 2>&1; then
#   problems+=("verification command failed — see /tmp/verify-tasks.log")
# fi

if [ ${#problems[@]} -gt 0 ]; then
  {
    echo "Task-state check failed:"
    printf '  - %s\n' "${problems[@]}"
  } >&2
  exit 2
fi

exit 0
