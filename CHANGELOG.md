# Changelog

## [1.0.0] - 2026-12-07

### Decisions

- Keep workflow gates deterministic, with explicit triggers for pauses, commit review and authorization of external actions.
- Let clear, bounded, reversible tasks proceed without a plan-approval round; ask only for unresolved consequential decisions.
- Keep routine interactions brief: scale plans and completion reports to the task, and use repository branch and commit conventions when they exist.

### Fixed

- Create parent directories before the documented skill installation commands.
- Warn users that uninstalling removes local changes and custom files in the installed skill directory.
