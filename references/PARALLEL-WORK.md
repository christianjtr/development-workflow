# Parallel work and non-overlapping ownership

Read this before delegating work to more than one agent, workstream or worktree. Parallelize only when tasks are genuinely independent.

For each workstream, define:

- Task identifier and outcome.
- Responsible agent/workstream.
- Owned modules and files.
- Files or areas that must not be changed.
- Shared interfaces and contracts.
- Dependencies and integration order.
- Acceptance criteria and validation.
- Branch name.

Agree on shared domain types, API contracts and foundational interfaces before parallel implementation begins. Integrate foundational work before dependent work.

Use separate Git worktrees when concurrent work is necessary and supported. Do not have multiple agents edit the same files or shared contracts concurrently. Avoid stacked branches unless there is a clear dependency and the relationship is documented.

Only the coordinator updates `HANDOFF.md`; workstreams report status in their pull request or to the coordinator. Delegated agents follow the same Preflight and commit gate: they do not commit, push or merge. The coordinator brings their changes to the user for review.

If a conflict or unplanned dependency appears, stop the overlapping work, identify the ownership boundary, agree on the interface or sequence, update the handoff, and then resume.
