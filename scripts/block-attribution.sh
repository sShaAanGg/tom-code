#!/usr/bin/env bash
# PreToolUse(Bash): deny `git commit` commands that carry a Claude co-author trailer.
# Works in any repo, unlike githooks/commit-msg. Best effort: pattern-matches the command text,
# so it cannot see `-F <file>` messages and unusual quoting can slip past or trip it.
set -euo pipefail

# No jq or bad input: stay out of the way instead of erroring on every Bash call.
cmd="$(jq -r '.tool_input.command // empty' 2>/dev/null)" || exit 0

# "git ... commit" within one command segment (handles `git -C dir commit`).
if grep -qE '(^|[^[:alnum:]])git[^;&|]*[[:space:]]commit([[:space:]]|$)' <<<"$cmd" &&
   grep -qiE 'co-authored-by:.*(claude|noreply@anthropic\.com)' <<<"$cmd"; then
  jq -n '{hookSpecificOutput: {
    hookEventName: "PreToolUse",
    permissionDecision: "deny",
    permissionDecisionReason: "[tom-code] Remove the Co-Authored-By: Claude trailer from the commit message, then commit again."
  }}'
fi
exit 0
