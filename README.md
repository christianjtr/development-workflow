# repo-development-workflow

An [Agent Skill](https://docs.claude.com/en/docs/claude-code/skills) for Claude Code that gives coding agents a consistent, human-reviewed workflow for repository development, reusable across projects.

It covers:

- Repository discovery and task intake before any change.
- Lightweight Trunk-Based Development + GitHub Flow, with `<type>/<domain>/<short-description>` branches.
- Conventional Commits, using the branch domain as the commit scope.
- Project continuity files: `MEMORY.md`, `HANDOFF.md`, ADRs and lightweight decision records.
- Non-overlapping ownership for parallel agents and worktrees.
- A mandatory human review gate before every commit; push, merge and deploy need separate approval.

## Contents

```text
SKILL.md                          # The skill: rules and workflow
references/ADR-template.md        # Architecture Decision Record
references/DECISION-template.md   # Lightweight product/technical decision
references/HANDOFF-template.md    # Operational handoff checkpoint
```

## Install

### For all your projects (personal skill)

```sh
git clone https://github.com/christianjtr/repo-development-workflow.git ~/.claude/skills/repo-development-workflow
```

### For a single project

Run from the project root:

```sh
git clone https://github.com/christianjtr/repo-development-workflow.git .claude/skills/repo-development-workflow
```

To share it with everyone working on the project, commit `.claude/skills/repo-development-workflow` without its `.git` folder, or add it as a git submodule.

### Update / uninstall

```sh
git -C ~/.claude/skills/repo-development-workflow pull   # update
rm -rf ~/.claude/skills/repo-development-workflow        # uninstall
```

Use the `.claude/skills/...` path instead for a project install.

## Usage

Claude Code loads the skill automatically when a task matches its description (planning or implementing changes, branching, commits, handoffs, decisions, review). You can also invoke it explicitly with `/repo-development-workflow`.

## Version

1.0.0
