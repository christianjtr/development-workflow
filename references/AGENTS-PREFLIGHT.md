# Git preflight (copy into project `AGENTS.md` or `CLAUDE.md`)

OpenCode loads `AGENTS.md` automatically and combines it with other instructions; it does not resolve conflicts. Copy the block below so the gate still applies when the agent does not invoke the skill.

```markdown
## Git preflight

Before creating, modifying or deleting files:

1. Inspect `git status`, the current branch, the default branch, recent history and existing branches.
2. Report in chat: current branch; working tree clean or a list of pre-existing WIP; whether a task branch is needed.
3. If the current branch is already dedicated to this task: report and continue.
4. If the current branch is the trunk (`main`, `master` or the repository default) or is not this task's branch: propose `<type>/<domain>/<short-description>`. If that name is clear, do not ask the user to invent one. Do not edit files until they accept it with `ok`, `lgtm`, `sigue` or `go ahead`. Those words accept the branch only; they are not commit approval. Then create and check out the branch.
5. If the working tree has pre-existing changes: do not switch branch, stash, reset, clean or mix work. Ask how to preserve them.

These instructions do not technically prevent edits on trunk. For a hard block, enable branch protection and required pull requests.
```
