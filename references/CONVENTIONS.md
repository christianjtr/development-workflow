# Branch and commit conventions

Read this when naming a branch or writing a commit message in a repository that has no convention of its own. The rules are in [SKILL.md](../SKILL.md) Section 3; this file holds the type meanings and examples.

## Branch types

Pattern: `<type>/<domain>/<short-description>`.

- `feat/` — new functionality.
- `fix/` — bug fixes.
- `refactor/` — structural changes without intended behavior changes.
- `docs/` — documentation-only work.
- `test/` — test additions or changes.
- `chore/` — maintenance and tooling.
- `perf/` — performance improvements.
- `build/` — build and dependency configuration.
- `ci/` — CI/CD changes.
- `spike/` — time-boxed investigation or proof of concept.

## Branch examples

```text
feat/workspace/agent-avatar-system
feat/ingestion/otlp-receiver
fix/traces/parent-span-correlation
refactor/domain/agent-identity
test/ingestion/otlp-validation
docs/architecture/event-model
spike/visualization/animation-performance
```

## Commit examples

Pattern: `<type>(<scope>): <description>`, with the branch domain as the scope.

```text
feat(workspace): add animated agent avatars
feat(ingestion): implement OTLP trace receiver
fix(traces): preserve parent span relationships
refactor(domain): separate agent identity from telemetry
test(ingestion): cover invalid payloads
docs(architecture): document telemetry ingestion flow
chore(deps): update development dependencies
perf(workspace): reduce unnecessary animation updates
```
