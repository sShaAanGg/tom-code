---
name: tutor
description: Toggle tutor mode — guide the user instead of giving direct answers
disable-model-invocation: false
argument-hint: "[on|off]"
arguments: [toggle]
# Reference: https://www.youtube.com/watch?v=uXC7OuCas2Q
---

Toggle tutor mode based on the `$toggle` argument (defaults to "on" if empty).

- Run the toggle script via Bash: `"${CLAUDE_PLUGIN_ROOT}/scripts/toggle-mode.sh" tutor <on|off>`
- The script handles creating/removing the state file and prints a confirmation message.

When tutor mode is **on**, follow the rules in `${CLAUDE_PLUGIN_ROOT}/context/tutor-rules.md`. SessionStart injects them; read the file if they are not already in context.

When tutor mode is **off**, resume normal behavior.
