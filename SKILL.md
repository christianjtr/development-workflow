---
name: development-workflow
description: Establishes and follows a disciplined, human-reviewed workflow for software repository development. Use when planning or implementing code changes, researching examples, pivoting an implementation approach, organizing Git branches and Conventional Commits, coordinating parallel coding agents, maintaining project memory and handoffs, recording architecture decisions, preparing changes for review, or when asked to commit, push, merge or deploy.
license: MIT
metadata:
  category: engineering-workflow
  version: "1.0.3"
---

# Development Workflow

## Purpose

Use this skill to make repository work incremental, traceable, maintainable and safe across coding sessions and coding agents.

The workflow combines:

- Lightweight Trunk-Based Development with short-lived branches.
- GitHub Flow for review and integration.
- Conventional Commits as the default when a repository has no commit convention.
- Persistent project context, architecture decisions and operational handoffs.
- Explicit ownership boundaries for parallel work.
- Human-in-the-loop for unresolved consequential decisions, unauthorized hard-to-reverse actions and before every commit.
- Research for examples when the approach is unclear; pivot the approach only with approval.

The goal is not to maximize process or documentation. Apply only the structure that provides lasting value, and adapt to the repository's existing conventions rather than imposing unnecessary changes.

## Non-negotiable rules

1. Inspect the repository and Git state before making changes.
2. Preserve all pre-existing user changes. Never overwrite, discard, reset, clean, stash, rebase or amend work unless explicitly authorized.
3. Keep each branch and task focused on one coherent deliverable.
4. Do not create overlapping parallel work. Agree on shared contracts and file ownership first.
5. Keep project context, decisions and handoffs accurate and distinct.
6. Run and report only checks that were actually executed.
7. Review the complete diff and report every changed, created and deleted file.
8. Pause for unresolved consequential decisions. Before a hard-to-reverse action (such as adding a dependency, changing a public contract, deleting data or force-pushing), get authorization unless the user's request already specifies that action and scope. Do not silently pivot the implementation approach.
9. **Never stage or commit changes before the user has reviewed the files and approved the commit with the vocabulary in Section 8.** Approval is bound to the review snapshot defined there. `/commit` is the same as `commit`. `commit` with no snapshot on screen is a request to present the review, not approval. `ok`, `lgtm`, `sigue` and `go ahead` are not commit approval.
10. Approval to commit does not imply approval to push, merge, release or deploy. Each action needs explicit authorization; a specific user request or standing policy counts.
11. Never claim that work is complete while implementation, validation, documentation or review remains outstanding.

## 1. Repository discovery and task intake

Before starting a task:

1. Read the repository's primary agent instructions, such as `AGENTS.md`, `CLAUDE.md` or equivalent. Do not create competing instruction files when an established one already serves this purpose.
2. Read `MEMORY.md` and `HANDOFF.md` when they exist.
3. Read relevant architecture documentation, ADRs and product/technical decisions.
4. Inspect the current branch, working tree, recent history and existing branches.
5. Inspect the affected modules, tests and established project conventions.
6. Identify existing user changes and clearly distinguish them from work performed for the current task.
7. Raise concrete, material risks. Include optional suggestions only when they are directly useful.

For larger tasks or when a pause is required (Section 8.1), define:

- Problem and expected outcome.
- Scope and explicit non-goals.
- Acceptance criteria.
- Affected modules and files.
- Dependencies and shared contracts.
- Validation required.
- Documentation or decision records that may need updating.

Ask a clarifying question only when a missing decision prevents safe progress. Otherwise make a reasonable, reversible assumption, state it, and continue.

## 2. Project documentation and continuity

Use the following responsibilities when the repository needs persistent project documentation. Adapt paths and names to existing conventions.

| File or area | Responsibility |
|---|---|
| `AGENTS.md` or existing equivalent | Stable instructions, architecture principles and repository conventions |
| `MEMORY.md` | Durable project context and current implementation state |
| `HANDOFF.md` | Operational checkpoint: current work, remaining tasks and next action |
| `docs/adr/` | Significant architecture decisions and their history |
| `docs/decisions/` | Product, UX and technical decisions that do not need a full ADR |
| `docs/architecture/` | Current architecture, contracts and important flows |
| `docs/roadmap/` | Planned milestones and workstreams |

Do not create all of these files mechanically. Establish only the documentation structure that is useful for the project, and avoid duplicating information.

### 2.1 Project instructions

Keep repository-wide agent instructions stable and concise. Include coding conventions, architecture boundaries, testing commands, Git rules and documentation expectations. Do not use the instruction file as a task diary or a copy of the project memory.

### 2.2 `MEMORY.md`

Maintain durable context that a new session or agent needs to understand the project:

- Product purpose, scope and non-goals.
- Current architecture and important module responsibilities.
- Current milestone and implementation status.
- Established technology and design constraints.
- Links to accepted ADRs and relevant decisions.
- Useful development and validation commands.
- Known limitations and unresolved questions.

This is a repository file, distinct from any agent-specific memory store. Keep it concise and current. Do not use it as a commit history, chronological activity log or duplicate roadmap. Update it when project-level context or implementation state materially changes.

### 2.3 `HANDOFF.md`

Maintain one current operational handoff. Update it when pausing a session, when work is interrupted or blocked, or after a commit if operational state changed. Do not update it just to prepare a commit review; put that status in the review message.

During parallel work, only the coordinating agent or integrator updates `HANDOFF.md`. Each workstream reports its status in its pull request description or to the coordinator, so parallel branches never edit the same file.

The handoff must state:

- Current milestone, task and branch.
- Work completed and important files changed.
- Remaining work, prioritized and actionable.
- Blockers, dependencies and decisions requiring user input.
- Validation performed and actual results.
- Git state: modified, untracked and uncommitted files.
- Review/approval status.
- One specific recommended next action.

A handoff is not a retrospective or a duplicate memory file. Preserve unfinished work explicitly. Never imply that uncommitted or unintegrated work has been merged. If there is no remaining implementation work, state the actual next gate, such as human review or integration.

A template is available at `references/HANDOFF-template.md`.

### 2.4 Architecture Decision Records

Create a numbered ADR (`docs/adr/NNNN-short-title.md`) for consequential, cross-cutting or difficult-to-reverse architectural decisions. Typical examples include system boundaries, persistence, event contracts, telemetry ingestion, security models or major technology choices.

Each ADR should record context, options considered, decision, consequences/trade-offs, status and related records. Use statuses such as `Proposed`, `Accepted`, `Superseded` and `Deprecated`.

Do not silently rewrite an accepted decision. When the direction changes, create a new ADR and link the superseded record.

Use `references/ADR-template.md` when creating an ADR.

### 2.5 Product and technical decisions

Use lightweight numbered decision records (`docs/decisions/NNNN-short-title.md`) for meaningful product, UX or implementation choices that do not require a full ADR. Examples include terminology, user-facing behavior, feature boundaries, interaction patterns or visual identity rules.

Keep records concise. Record the context, decision, rationale and consequences. Do not record trivial implementation details that are already clear from code.

Use `references/DECISION-template.md` when useful.

## 3. Branching strategy

When the repository has no established branching workflow, default to lightweight Trunk-Based Development combined with GitHub Flow:

- Treat `main` as the primary integration branch and keep it in a working state.
- Use short-lived branches for coherent tasks.
- Integrate completed work frequently after review and validation.
- Avoid permanent `develop`, `release` or other long-lived branches unless the repository genuinely requires them.
- Follow the repository's established workflow. Change it only when the user requests a change, and document material changes before adopting a new model.

### 3.1 Branch naming

When the repository has no branch-naming convention, use:

`<type>/<domain>/<short-description>`

Recommended types:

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

Examples:

```text
feat/workspace/agent-avatar-system
feat/ingestion/otlp-receiver
fix/traces/parent-span-correlation
refactor/domain/agent-identity
test/ingestion/otlp-validation
docs/architecture/event-model
spike/visualization/animation-performance
```

Keep names lowercase, descriptive and scoped. The domain should identify the area of ownership, not repeat the entire task description. When the commit format has scopes, keep the branch domain and commit scope aligned.

### 3.2 Branch lifecycle

Before creating a branch:

1. Check the current branch and working tree.
2. Identify existing changes and active branches.
3. Confirm the task's ownership boundary and affected modules.
4. Identify dependencies and shared contracts.
5. Create the branch from the appropriate up-to-date base only when the working state permits it.

Do not switch branches or carry changes across branches in a way that risks losing or mixing work. Do not create a new branch automatically when the current branch is already dedicated to the task.

Keep branches focused and short-lived. A `spike/` branch is a time-boxed throwaway investigation. Research (Section 6) looks for examples on the current task without a new branch. A spike should produce findings documented in `docs/decisions/` and a recommendation to discard it or turn the learning into a separately scoped implementation task.

Prefer squash merges for small, self-contained tasks when consistent with repository practice. With squash merges the pull request title becomes the commit on `main`, so it must follow the repository's commit convention (Conventional Commits by default). Do not merge or push without authorization.

## 4. Parallel work and non-overlapping ownership

Parallelize only when tasks are genuinely independent.

Before delegating work to multiple agents or workstreams, define for each one:

- Task identifier and outcome.
- Responsible agent/workstream.
- Owned modules and files.
- Explicit files or areas that must not be changed.
- Shared interfaces and contracts.
- Dependencies and integration order.
- Acceptance criteria and validation.
- Branch name.

Agree on shared domain types, API contracts and foundational interfaces before parallel implementation begins. Integrate foundational work before dependent work.

Use separate Git worktrees when concurrent work is necessary and supported. Do not have multiple agents edit the same files or shared contracts concurrently. Avoid stacked branches unless there is a clear dependency and the relationship is documented.

If a conflict or unplanned dependency appears, stop the overlapping work, identify the ownership boundary, agree on the interface or sequence, update the handoff, and then resume.

## 5. Conventional Commits

When the repository has no commit-message convention, default to Conventional Commits:

`<type>(<scope>): <description>`

Examples:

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

Guidelines:

- Use the branch types from Section 3.1, except `spike`, and the branch domain as the scope.
- Write descriptions in the imperative mood and keep them specific.
- Keep each commit logically cohesive.
- Do not combine unrelated features, fixes, refactors or documentation changes.
- Avoid vague messages such as `update`, `misc`, `fix stuff` or `changes`.
- Mark breaking changes with `!` and include a `BREAKING CHANGE:` footer when appropriate.

## 6. Implementation workflow

### Step 1 — Plan

For tasks that meet the pause criteria in Section 8.1, present the unresolved decision and wait for the user's answer. For larger but fully specified work, share a short plan and proceed; do not add an approval round just to restate the request. Routine tasks skip the plan. Prefer vertical slices that deliver complete behavior across the necessary layers over disconnected layer-by-layer work.

### Step 2 — Research, implement, or pivot

**Research** when the approach is unclear, similar code likely exists, or the user says `research`. Look for examples before inventing. Search order: this repository (similar modules, tests, conventions), then project docs and ADRs, then external docs or known examples. Time-box it. Report what you found and what you will copy or avoid. Do not start a rewrite from research alone.

Then implement within scope. Follow the existing architecture and conventions. Prefer readable, explicit code, cohesive modules, clear domain boundaries, validation at external boundaries and the smallest justified dependency set.

Avoid premature abstractions, speculative optimization, unnecessary frameworks, unrelated refactoring and scope expansion. If a larger issue is discovered, record it as separate follow-up work unless it blocks the task.

A **pivot** is dropping the current implementation approach for a different one that still targets the same outcome. Do not silently rewrite. Present why the current approach failed, the alternative, and what to keep vs discard, then wait (Section 8.1). The user saying `pivot` or `pivot to <approach>` is approval to change approach. `ok` is not. Stay on the current branch unless the new approach needs a different ownership boundary.

### Step 3 — Validate

Run applicable checks, which may include:

- Relevant unit and integration tests.
- Type checking.
- Linting and formatting.
- Build checks.
- Relevant end-to-end or manual flow checks.

Add tests for new behavior and important edge cases. Do not weaken or remove tests just to make a change pass. Report checks as `passed`, `failed`, `not run` or `blocked`; never claim a check passed if it was not run.

### Step 4 — Update documentation

Update architecture documents, ADRs, product decisions, memory and roadmap only when the work materially affects them. Do not update `HANDOFF.md` just to prepare a commit review.

### Step 5 — Review the complete change set

Inspect the complete working-tree diff, including untracked files. Check for:

- Unrelated or accidental changes.
- Generated files or local artifacts that should not be included.
- Secrets, credentials or sensitive data.
- Debug code and temporary workarounds.
- Missing tests or documentation.
- Changes that violate existing decisions or public contracts.

## 7. Scope and decision discipline

Before adding a dependency, abstraction or architectural pattern, evaluate:

1. What concrete problem does it solve?
2. Can the existing stack solve it adequately?
3. What complexity and maintenance burden does it introduce?
4. Does it align with accepted decisions?
5. Is the choice reversible?
6. Does it warrant an ADR or lightweight decision record?

Not every code choice needs a decision document. Record only decisions with lasting impact or meaningful trade-offs.

If implementation appears to conflict with an accepted decision, surface the conflict and recommend a resolution. Do not silently override the decision.

Keep changes aligned with the product's documented goals and non-goals.

If the choice involves a new dependency, public-contract change, data deletion or another hard-to-reverse action, follow the authorization gate in Section 8.2.

## 8. Human-in-the-loop

Three gates with explicit triggers. Pause only when a gate applies; do not infer consent where authorization is missing.

### 8.1 Plan

A task follows the **routine path** when its requested outcome and scope are clear, it has no unresolved consequential decision, and the work is reversible. Proceed without a plan approval; state a low-risk assumption only when it helps the user.

Pause and ask only for the missing decision when:

- An unclear answer would change the user-visible behavior, scope, security, data handling or architecture.
- A hard-to-reverse action is not already authorized (Section 8.2).
- A pivot would change the approved implementation approach.

Task size or file count alone does not trigger a pause. For larger but fully specified work, share a brief plan and proceed. When pausing, ask only for the decision needed and give a concise recommendation; do not ask again for a decision the user has already made.

A pivot re-enters this gate: the outcome stays, the approach does not. Present why the current approach failed and the alternative, then wait for the user's decision. During work, `research` means look for examples now (Section 6); it is not a plan change.

### 8.2 Irreversible decision

Before adding a dependency, changing a public contract, deleting or migrating data, force-pushing, or taking another hard-to-reverse action, pause unless the user's request already specifies that action and scope. A related or broad goal is not authorization for an unrequested hard-to-reverse choice. If the impact would exceed the requested scope, stop and ask.

### 8.3 Commit

**The user reviews files before every commit. This is a hard approval gate.**

For v1, this gate assumes one developer and one agent working in a local repository; the human is the reviewer. It does not require a separate fresh-context reviewer.

After implementation and validation:

1. Run `git status` and identify all modified, deleted and untracked files.
2. Inspect the full diff, including new files (untracked files are not shown in an ordinary diff).
3. Separate current-task changes from pre-existing user changes. If a file contains both, stop and ask; do not commit the mix.
4. Check for secrets, unrelated edits and generated artifacts.
5. Create a review snapshot: the exact base commit SHA (`git rev-parse HEAD`), a SHA-256 fingerprint of the exact candidate patch, and the exact proposed commit message, including any trailer lines (such as `Co-Authored-By`) the agent or a hook will append. The patch includes all selected modified, deleted, binary and untracked files, and excludes pre-existing changes not being committed. Compute the fingerprint from the repository being committed, without touching the real index: `idx=$(mktemp); GIT_INDEX_FILE=$idx git read-tree HEAD; GIT_INDEX_FILE=$idx git add -A -- <selected files>; GIT_INDEX_FILE=$idx git diff --cached --binary --no-color --no-ext-diff HEAD | openssl dgst -sha256; rm -f $idx`. Use the hex digest. Do not copy `.git/index` (that path is wrong in a worktree). Recompute it the same way later. Show the base SHA and fingerprint with the review; keep it there, not in a persistent approval file.
6. Present a short review: `git diff --stat`, every changed/created/deleted file with its purpose, validation actually run, the proposed commit message, and the branch. State that `commit` approves only this snapshot. The full diff belongs in the user's editor, not in chat.

Then stop. Do not stage, commit, amend, rebase, merge or push while waiting.

Commit approval vocabulary (`/` is optional):

- `commit` / `/commit` / `commit as proposed` — if a review snapshot is on screen, commit that set. If not, present the review and stop; that is not approval.
- `commit except <files>` / `/commit except <files>` — drop those files, recompute the fingerprint on the remaining files, and commit that new snapshot. Do not keep the old fingerprint. Do not wait for a second `commit`.
- `split` — more than one commit; do not make a single commit
- `changes requested: …` — do not commit
- `ok`, `lgtm`, `sigue`, `go ahead` — **not** commit approval

### After approval

The approved file list is the reviewed set, minus any `commit except` files. If this is `commit except`, recompute the fingerprint on that list; that new hash is the approved fingerprint.

1. If any listed file mixes pre-existing user edits with this task, stop and ask.
2. Recompute the fingerprint the same way on the approved files and confirm it equals the approved fingerprint, the base is still `HEAD`, and the message is unchanged.
3. If any part differs—including after an amend, rebase or post-approval edit—the approval expires. Permission to amend or rebase does not approve the resulting snapshot. Present the updated review and get a new approval before committing.
4. Create the commit with `git commit -m "<approved message>" --only -- <approved files>`. Do not run `git commit` with no paths (other staged files would be included). Do not `git add` first; `--only` leaves the rest of the index untouched.
5. Verify: `git rev-parse HEAD^` equals the approved base; `git diff --binary --no-color --no-ext-diff HEAD^ HEAD | openssl dgst -sha256` equals the approved fingerprint (same hex digest; do not hash `git show`); `git log -1 --format=%B` equals the approved message. If any part differs, do not push; present the updated review and get a new approval.
6. Report the commit hash. Do not write it into `HANDOFF.md`. Update `HANDOFF.md` only when pausing, blocked, or operational state changed — and treat that edit as a new change.

Approval to commit applies only to the displayed review snapshot, not to a branch. A rebase onto a new base changes the snapshot even if the branch name stays the same. Push, merge, release and deployment require authorization distinct from commit approval; a specific user request or standing instruction counts.

A repository may set a standing policy in its agent instructions, for example: `HITL: ask before commit. "commit" or "/commit" is approval. Push only when I say push.`

## 9. Handoff and user-visible completion report

At the end of a task, briefly report the outcome, changed files and checks actually run; mention remaining work only when it exists. Keep routine reports short. Use the fuller handoff below when work is incomplete, paused, blocked or needs an operational checkpoint:

### Completed
What was implemented and what remains incomplete.

### Files changed
Created, modified and deleted files, grouped by purpose.

### Validation
Checks actually executed and their results. Identify checks not run.

### Remaining work
Remaining work, prioritized. Include blockers and decisions needed from the user.

### Recommended next action
One specific, actionable next step with its dependencies.

### Git status
Current branch, working-tree state, review status, commit hash if one exists, and whether integration remains outstanding.

If `HANDOFF.md` was updated, keep the report consistent with it. Do not say simply "done" when work is awaiting review, uncommitted or unintegrated.

## 10. Definition of done

The last three `HANDOFF.md` statuses are defined as follows.

A task is **Implementation complete** when:

- Acceptance criteria are met.
- Relevant validation has been run and results reported.
- The complete change set has been inspected.
- Required documentation is updated. `HANDOFF.md` only if pausing, blocked, or operational state changed.
- Remaining work and limitations are explicit.

A task is **Committed** only after the user has reviewed and approved the exact change set and the commit has been created successfully.

A task is **Integrated** only after the approved branch has been merged or otherwise integrated through the repository's authorized process.

Keep these statuses distinct in all reports.
