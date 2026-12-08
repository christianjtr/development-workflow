# development-workflow

An [Agent Skill](https://agentskills.io) that gives coding agents a consistent, human-reviewed repository development workflow, reusable across projects. It works with any agent that supports `SKILL.md` skills, including Claude Code, Codex, OpenCode, and Antigravity.

<p align="center">
  <img src="assets/development-workflow.jpeg" alt="Development workflow for coding agents: human-reviewed, consistent, reusable" width="90%">
</p>

It covers:

- Repository discovery and task intake before any change.
- Lightweight Trunk-Based Development + GitHub Flow, with a default `<type>/<domain>/<short-description>` branch pattern.
- Conventional Commits as the default when a repository has no commit convention.
- Project continuity files: `MEMORY.md`, `HANDOFF.md`, ADRs and lightweight decision records.
- Non-overlapping ownership for parallel agents and worktrees.
- A v1 commit gate for one developer and one local agent, with human approval bound to the reviewed patch; push, merge and deploy need separate authorization.
- Research for examples when the approach is unclear; pivot the approach only with approval.

## Workflow

```mermaid
sequenceDiagram
  actor User
  participant Agent

  Agent->>Agent: Inspect repo, memory, git
  alt Consequential decision is unresolved
    Agent->>User: Focused question and recommendation
    User-->>Agent: decide / revise scope / stop
  else Clear, reversible task
    Agent->>Agent: State assumptions if useful, then proceed
  end
  Agent->>Agent: Branch and implement
  opt Research
    Agent->>Agent: Examples in repo, then docs
    Agent->>User: Findings
  end
  alt Pivot
    Agent->>User: Why it failed, alternative
    User-->>Agent: pivot / keep going / stop
  end
  alt Hard-to-reverse action is not authorized
    Agent->>User: Ask before acting
    User-->>Agent: approve / stop
  end
  Agent->>Agent: Validate
  Agent->>User: Review (diff, files, checks, base SHA, patch fingerprint, message)
  User-->>Agent: commit / except / split / changes requested
  opt Push authorized
    User-->>Agent: push / merge / deploy
  end
```

A task follows the **routine path** when its outcome and scope are clear, no consequential decision is open, and the work is reversible; proceed without plan approval. Pause only for a missing decision that affects behavior, scope, security, data or architecture, or for a hard-to-reverse action the user has not authorized. Task size alone does not trigger a pause. Larger but fully specified work can get a brief plan without an extra approval round. **Research** looks for examples (this repo, then docs) without changing direction. A **pivot** changes the implementation approach for the same outcome and requires the user's decision.

For the v1 commit gate, the human reviews the exact change before each commit. Approval is bound to three things: the base commit, a SHA-256 **patch fingerprint** (a hash of the exact diff), and the proposed commit message. Any change to that snapshot expires approval.

The agent hashes the patch for the review, again just before committing, and again after the commit (`git diff` against the parent, not `git show`). If the hash does not match, they stop and ask again. `commit except <files>` drops those files, hashes the smaller patch, and commits that new snapshot — no second `commit`.

The commit itself uses `git commit --only -- <approved files>`, so only those files go in. Other staged files stay uncommitted. Say `commit` or `/commit` (same word; the `/` is optional). With no snapshot yet, that means show the review, not approval. After the snapshot, that means record it. `ok` / `lgtm` / `sigue` / `go ahead` alone are not approval. Push, merge and deploy need separate authorization.

## Contents

```text
SKILL.md                          # The skill: rules and workflow
CHANGELOG.md                      # Workflow decisions and notable changes
LICENSE                           # MIT
assets/development-workflow.jpeg  # README hero image
references/ADR-template.md        # Architecture Decision Record
references/DECISION-template.md   # Lightweight product/technical decision
references/HANDOFF-template.md    # Operational handoff checkpoint
```

## Install

### With the skills CLI

Install the latest version from the default branch:

```sh
npx skills add christianjtr/development-workflow
```

To pin a release, append its Git tag to the repository name, for example `@vX.Y.Z`.

### Manual installation

Clone once into the shared `.agents/skills` folder, then link it for the agents that use a different folder.

| Agent | Global folder | Project folder |
|---|---|---|
| Codex | `~/.agents/skills` | `.agents/skills` |
| OpenCode | `~/.config/opencode/skills` (also `~/.agents/skills`, `~/.claude/skills`) | `.agents/skills` |
| Antigravity | `~/.gemini/config/skills` | `.agents/skills` |
| Claude Code | `~/.claude/skills` | `.claude/skills` |

### For all your projects

```sh
mkdir -p ~/.agents/skills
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
mkdir -p .agents/skills
git clone https://github.com/christianjtr/development-workflow.git .agents/skills/development-workflow

# Claude Code
mkdir -p .claude/skills && ln -s ../../.agents/skills/development-workflow .claude/skills/development-workflow
```

To share it with everyone working on the project, commit it without its `.git` folder, or add it as a git submodule.

### Update / uninstall

Before uninstalling, check for local changes or custom files in the skill directory; the command below permanently deletes them.

```sh
git -C ~/.agents/skills/development-workflow pull   # update
rm -rf ~/.agents/skills/development-workflow        # uninstall, then remove the links
```

## Usage

Agents load the skill automatically when a task matches its description (planning or implementing changes, branching, commits, handoffs, decisions, review). You can also ask for it by name, for example `/development-workflow` in Claude Code.

## License

[MIT](LICENSE)
