# Git preflight (copy into project `AGENTS.md` or `CLAUDE.md`)

OpenCode loads `AGENTS.md` automatically and combines it with other instructions; it does not resolve conflicts. Copy the block below so the gate still applies when the agent does not invoke the skill.

```markdown
## Git preflight

Before creating, modifying or deleting files:

1. Inspect `git status`, the current branch, the default branch, recent history and existing branches.
2. Run the Git commands first, then report once: current branch; working tree clean or a list of pre-existing WIP; whether a task branch is needed.
3. If the current branch is already dedicated to this task: report and continue.
4. If the current branch is the trunk (`main`, `master` or the repository default) or is not this task's branch: propose `<type>/<domain>/<short-description>`. If that name is clear, do not ask the user to invent one. Do not edit files until they accept it with `ok`, `lgtm`, `sigue` or `go ahead`. Those words accept the branch only; they are not commit approval. Then create it with `git switch -c <branch>`; with a clean tree, update the base first.
5. If the working tree has pre-existing changes: `git switch -c` keeps them in place and is allowed after `ok`. Do not check out an existing branch, stash, reset or clean. List the WIP; it stays out of task commits. If a file the task must edit already has WIP, ask first.

These instructions do not technically prevent edits on trunk. For a hard block, enable branch protection and required pull requests.
```
