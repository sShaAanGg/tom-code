#!/usr/bin/env bash
# SessionStart: turn tutor mode on and inject its rules, or warn once if jq is missing.
# One script, not two hooks: hooks for an event run in parallel, and the rules must not
# be injected when the mode could not be turned on.
set -euo pipefail

ROOT="${CLAUDE_PLUGIN_ROOT:-.}"

if ! command -v jq >/dev/null 2>&1; then
  # Hand-written JSON, since jq is what's missing. systemMessage is shown to the user.
  echo '{"systemMessage":"[tom-code] jq not found: tutor mode auto-start, the end-of-turn quiz and commit trailer blocking are off. Install jq to enable them."}'
  exit 0
fi

"$ROOT/scripts/toggle-mode.sh" tutor on
cat "$ROOT/context/tutor-rules.md"
