# Changelog

User-facing changes per version. Format: [Keep a Changelog](https://keepachangelog.com), versioning: [SemVer](https://semver.org).

## [0.3.0] - 2026-12-02

### Added
- Commit rules (concise messages, no Claude trailer, change map) are injected into every session.
- `git commit` commands with a Claude co-author trailer are denied (best effort).
- Full tutor mode rules are injected into every session, so default-on tutor mode works in any repo.
- Warning at session start when Bash or `jq` is missing.

### Fixed
- Hooks no longer error without `jq` or in PowerShell; features that need Bash and `jq` are skipped.
- Bash scripts keep LF line endings on Windows checkouts.

## [0.2.0] - 2026-11-26

### Changed
- Tutor mode quizzes once at the end of a turn instead of after every edit, focusing on core logic.

### Fixed
- Toggling tutor or leetcode mode in one session no longer affects other sessions.

## [0.1.4] and earlier

Not tracked. See `git log`.
