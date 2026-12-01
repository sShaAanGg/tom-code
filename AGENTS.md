# Rules
The rules live in the plugin so every user gets them. Edit them there, not here.

- Commit rules (no attribution trailer, concise messages, change map): [context/commit-rules.md](context/commit-rules.md)
  - Injected by the SessionStart hook in [hooks/hooks.json](hooks/hooks.json)
  - Trailer blocked (best effort) by [scripts/block-attribution.sh](scripts/block-attribution.sh), and stripped by [githooks/commit-msg](githooks/commit-msg)
- Tutor mode (on by default, `/tutor off`): [context/tutor-rules.md](context/tutor-rules.md)
  - Injected by SessionStart; toggled by [skills/tutor/SKILL.md](skills/tutor/SKILL.md)
  - Per-turn quiz: [scripts/tutor-quiz.sh](scripts/tutor-quiz.sh)
- Leetcode mode (`/leetcode on`): [skills/leetcode/SKILL.md](skills/leetcode/SKILL.md)
