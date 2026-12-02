# tom-code

```
/plugin install tom-code --marketplace sShaAanGg/tom-code
```
Requires Claude Code 2.1.275+, Bash and `jq`. On Windows, use WSL, or Git Bash plus `jq`.
Without them you get a warning at session start, and tutor mode auto-start, the quiz and trailer blocking are off. Commit rules still load.

## Project Structure

```
tom-code/
├── .claude-plugin/
│   ├── marketplace.json    # Marketplace listing for `/plugin install`
│   └── plugin.json         # Plugin manifest (name, version, author)
├── .claude/
│   └── settings.json       # Project settings: acceptEdits mode, SessionStart sets core.hooksPath
├── agents/
│   └── reviewer.md         # `reviewer` subagent: reviews uncommitted changes
├── commands/
│   └── status.md           # `/status` slash command: one-line repo status
├── githooks/
│   ├── commit-msg          # Git hook: strips Claude Co-Authored-By trailers
│   └── pre-commit          # Git hook: warns when this README tree drifts from tracked files
├── hooks/
│   └── hooks.json          # Hook config: SessionStart (tutor on + commit/tutor rules), SessionEnd, PreToolUse, PostToolUse, Stop
├── context/
│   ├── commit-rules.md     # Commit rules injected into every session by SessionStart
│   └── tutor-rules.md      # Tutor rules injected into every session by SessionStart
├── scripts/
│   ├── block-attribution.sh # PreToolUse(Bash): deny git commit with a Claude co-author trailer
│   ├── session-start.sh    # SessionStart: tutor on + rules, or warn if jq is missing
│   ├── toggle-mode.sh      # Per-session tutor/leetcode flags in ${CLAUDE_PLUGIN_ROOT}/.state/
│   └── tutor-quiz.sh       # End-of-turn quiz: record edited files, block Stop once to quiz
├── skills/
│   ├── tutor/
│   │   └── SKILL.md        # `/tutor on|off`: Socratic tutor mode
│   ├── leetcode/
│   │   └── SKILL.md        # `/leetcode on|off`: progressive hints for problems
│   ├── project-notes/
│   │   └── SKILL.md        # `project-notes` skill: summarizes git state
│   ├── changemap/
│   │   └── SKILL.md        # `/changemap [chat|md] [ref]`: annotated change summary
│   └── tracesupport/
│       └── SKILL.md        # `/tracesupport [chat|md] [ref]`: data/control flow walkthrough
├── .gitattributes          # LF line endings for Bash scripts (Windows checkouts)
├── AGENTS.md               # Project instructions (imported by CLAUDE.md)
├── CHANGELOG.md            # User-facing changes per version
├── CLAUDE.md               # Claude Code project instructions
└── README.md
```

## Development Setup

After cloning, enable the repo's git hooks (`githooks/`):

```
git config core.hooksPath githooks
```

Opening this repo in Claude Code runs this automatically (SessionStart hook in `.claude/settings.json`).

### Hook commands run in two shells

Claude Code runs hook commands in `sh`/Git Bash, or in PowerShell on Windows without Git Bash, and has no per-OS switch. So each command in `hooks/hooks.json` is valid in both:

```
echo --% >/dev/null;: ' | out-null
<#'
<Bash half>; exit $?
#>
<PowerShell half>
```

Bash sees the first lines as a quoted string and exits before `#>`. PowerShell sees the Bash half as a `<# #>` comment. Use `$CLAUDE_PLUGIN_ROOT` without braces, so each shell reads the environment variable.

## Usage

Load the plugin for one session with `--plugin-dir`, from any project directory:

```
cd /path/to/other-project
claude --plugin-dir /path/to/tom-code
```

The plugin is active only for that session. Repeat the flag to load several plugins:
`claude --plugin-dir /path/to/tom-code --plugin-dir /path/to/other-plugin`.

## Features
1. **Commit rules** — no attribution trailer, concise messages. Injected into every session via SessionStart (`context/commit-rules.md`).  
    a. Concise messages are prompt-only (needs judgment). Also set `"attribution": {"commit": ""}` in `~/.claude/settings.json` yourself.  
    b. Trailer blocking is best effort: a PreToolUse hook denies common `git commit` commands containing it, in any repo. It matches command text, so it cannot see `-F <file>` messages, can miss unusual syntax, and can deny a message that merely mentions the trailer. Needs `jq`; without it the check is skipped.  
    c. In this repo, the `commit-msg` hook (`git config core.hooksPath githooks`) also strips it from the final message, unless skipped with `--no-verify`.
2. **Tutor mode** (`/tutor on|off`, on by default) — Claude guides with questions instead of direct answers. After code edits, quizzes you about the change. ([Reference](https://www.youtube.com/watch?v=uXC7OuCas2Q))  
    a. Quizzes once per turn, not per edit: PostToolUse records edited files, the Stop hook blocks once to quiz on core logic (labels from `/changemap`). Non-edit turns (explanations) rely on the prompt rule in `context/tutor-rules.md` only: it works well enough, and a hook would cost an extra model call every turn.  
    b. Sometimes I feel the mode is a bit too harsh to work in, but maybe it's actually helpful for learning.  
    c. This will likely cause you to spend MORE time & credits on the task, so use with caution.
3. **Leetcode mode** (`/leetcode on|off`) — Progressive hints for algorithm problems. Inspired by [LeetCode](https://leetcode.com).
4. **Commit change map** — For `feat`/`fix`/`perf` commits, the commit body includes a map of what changed: core logic vs. wiring, where to start reading.
5. **Change map** (`/changemap [chat|md] [commit-ref]`) — On-demand annotated summary of changes. Labels files as core logic, wiring/config, boilerplate, or trivial.
6. **Trace support** (`/tracesupport [chat|md] [commit-ref]`) — Walks through data/control flow with concrete examples and flow charts (ASCII in chat, Mermaid in md).
