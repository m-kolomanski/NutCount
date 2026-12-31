#!/usr/bin/env bash
# Blocks file edits inside tests/. Humans own the tests.
# NUTCOUNT_ALLOW_TESTS=1 lifts the block for the initial smoke test task.
# Shell commands are not covered here; CI and CODEOWNERS are the backstop.
[ "${NUTCOUNT_ALLOW_TESTS:-}" = "1" ] && exit 0
command -v jq >/dev/null || { echo "guard-tests: jq is required" >&2; exit 2; }
file=$(jq -r '.tool_input.file_path // .tool_input.notebook_path // empty') || {
  echo "guard-tests: could not read hook input" >&2; exit 2; }
[ -z "$file" ] && exit 0
root=$(realpath -m "${CLAUDE_PROJECT_DIR:-.}")
case "$file" in /*) ;; *) file="$root/$file" ;; esac
# Matches tests/ in any checkout or worktree, not only the project root.
top=$(git -C "$(dirname "$file")" rev-parse --show-toplevel 2>/dev/null || echo "$root")
case "$(realpath -m "$file")" in
  "$root"/tests/*|"$(realpath -m "$top")"/tests/*)
    echo "tests/ is owned by humans. Describe the needed change in the PR and tag @m-kolomanski." >&2
    exit 2 ;;
esac
exit 0
