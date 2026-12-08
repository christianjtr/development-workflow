# Changelog

## [1.0.2] - 2026-12-08

### Changed

- Define how to compute the patch fingerprint without staging (temporary index), so it covers untracked, deleted and binary files.
- Require the proposed commit message to include trailer lines (such as `Co-Authored-By`) so the final message matches the approved one.
- Remove an unclear sentence about parallel-work guidance from the README.

## [1.0.1] - 2026-12-08

### Changed

- Bind commit approval to the reviewed base commit, candidate patch fingerprint and proposed commit message.
- Require a new sign-off whenever the approved snapshot changes after review.
- Scope the v1 commit gate to one developer, one local agent and human review; defer independent fresh-context review.

## [1.0.0] - 2026-12-07

### Decisions

- Keep workflow gates deterministic, with explicit triggers for pauses, commit review and authorization of external actions.
- Let clear, bounded, reversible tasks proceed without a plan-approval round; ask only for unresolved consequential decisions.
- Keep routine interactions brief: scale plans and completion reports to the task, and use repository branch and commit conventions when they exist.

### Fixed

- Create parent directories before the documented skill installation commands.
- Warn users that uninstalling removes local changes and custom files in the installed skill directory.
