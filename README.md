# development-workflow

An [Agent Skill](https://agentskills.io) that gives coding agents a consistent, human-reviewed workflow for repository development, reusable across projects. It works with any agent that supports `SKILL.md` skills, such as Claude Code, Codex, OpenCode and Antigravity.

<p align="center">
  <img src="assets/development-workflow.jpeg" alt="Development workflow for coding agents: human-reviewed, consistent, reusable" width="350">
</p>

It covers:

- Repository discovery and task intake before any change.
- Lightweight Trunk-Based Development + GitHub Flow, with `<type>/<domain>/<short-description>` branches.
- Conventional Commits, using the branch domain as the commit scope.
- Project continuity files: `MEMORY.md`, `HANDOFF.md`, ADRs and lightweight decision records.
- Non-overlapping ownership for parallel agents and worktrees.
- Human-in-the-loop at plan (non-trivial work), irreversible decisions, and before every commit; push, merge and deploy need separate approval.

## Workflow

```mermaid
sequenceDiagram
  actor User
  participant Agent

  Agent->>Agent: Inspect repo, memory, git
  alt Non-trivial
    Agent->>User: Short plan (objective, files, non-goals)
    User-->>Agent: go-ahead / change scope / stop
  end
  Agent->>Agent: Branch and implement
  alt Irreversible
    Agent->>User: Ask before acting
    User-->>Agent: approve / stop
  end
  Agent->>Agent: Validate
  Agent->>User: Review (diff --stat, files, tests, message)
  User-->>Agent: commit / except / split / changes requested
  opt Push authorized
    User-->>Agent: push / merge / deploy
  end
```

A task is **trivial** when the change is already specified, one concern, and reversible with no open decision — then the plan step is skipped. Otherwise it is non-trivial. Irreversible means a new dependency, public-contract change, data deletion, or force-push. `ok` / `lgtm` / `sigue` are not commit approval.

## Contents

```text
SKILL.md                          # The skill: rules and workflow
LICENSE                           # MIT
assets/development-workflow.jpeg  # README hero image
references/ADR-template.md        # Architecture Decision Record
references/DECISION-template.md   # Lightweight product/technical decision
references/HANDOFF-template.md    # Operational handoff checkpoint
```

## Install

Clone once into the shared `.agents/skills` folder, then link it for the agents that use a different folder.

| Agent | Global folder | Project folder |
|---|---|---|
| Codex | `~/.agents/skills` | `.agents/skills` |
| OpenCode | `~/.agents/skills` (also reads `~/.claude/skills`) | `.agents/skills` |
| Antigravity | `~/.gemini/config/skills` | `.agents/skills` |
| Claude Code | `~/.claude/skills` | `.claude/skills` |

### For all your projects

```sh
git clone https://github.com/christianjtr/development-workflow.git ~/.agents/skills/development-workflow

# Claude Code
mkdir -p ~/.claude/skills && ln -s ~/.agents/skills/development-workflow ~/.claude/skills/development-workflow
# Antigravity
mkdir -p ~/.gemini/config/skills && ln -s ~/.agents/skills/development-workflow ~/.gemini/config/skills/development-workflow
```

Skip the links for agents you don't use.

### For a single project

Run from the project root:

```sh
git clone https://github.com/christianjtr/development-workflow.git .agents/skills/development-workflow

# Claude Code
mkdir -p .claude/skills && ln -s ../../.agents/skills/development-workflow .claude/skills/development-workflow
```

To share it with everyone working on the project, commit it without its `.git` folder, or add it as a git submodule.

### Update / uninstall

```sh
git -C ~/.agents/skills/development-workflow pull   # update
rm -rf ~/.agents/skills/development-workflow        # uninstall, then remove the links
```

## Usage

Agents load the skill automatically when a task matches its description (planning or implementing changes, branching, commits, handoffs, decisions, review). You can also ask for it by name, for example `/development-workflow` in Claude Code.

## Version

1.0.0

## License

[MIT](LICENSE)
