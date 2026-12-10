# Development Workflow

> [!IMPORTANT]
> **Status:** early release, being tested in personal use. Expect changes between tags.

A skill is a set of instructions and reference files for an AI coding assistant. This one helps it work safely in a software project while keeping you in control. It works with agents that support [`SKILL.md`](https://agentskills.io), including Claude Code, Codex, OpenCode, Antigravity, and Cursor.

<p align="center">
  <img src="assets/development-workflow.jpeg" alt="A human-reviewed development workflow for coding agents" width="95%">
</p>

## Motivation

While improving my own GitHub repositories with coding agents, I kept running into the same problems. They jump straight into coding, commit without a proper review, or leave the repo hard to pick up in the next session.

This skill is the workflow I built to fix that. The agent checks Git state and agrees on a branch before editing, shows you the exact change before every commit, and leaves notes so the next session can continue where this one stopped. It is plain instructions, not a plugin or a tool, so it stays easy to read, change, and drop.

## What this skill does

It guides an agent to:

- Report the current branch and any pre-existing Git changes before the first file edit.
- Stay off the default branch until you accept a proposed task branch.
- Inspect the repository and preserve your existing work.
- Keep each task focused on the outcome you requested.
- Ask before making choices that could change behavior, data, security or architecture, or be hard to undo.
- Validate changes and explain what changed.
- Get your approval before every commit.

The **v1 commit gate** is designed for one developer and one agent working locally. You are the reviewer. The separate guide for parallel work is optional guidance; it does not add team or PR review automation.

## How it works

1. Tell the agent the outcome you want. Start with `@development-workflow` (or the agent's `skill` tool) so it loads the full skill, not only the advertised name and description.
2. The agent runs Git, then reports the current branch and any pre-existing changes once. If it is on `main` (or the default branch), it proposes a task branch and waits for `ok` before editing.
3. It follows the project's conventions, makes the change, and runs relevant checks.
4. Before committing, it shows you the files changed, the checks run, and the exact change it wants to save.
5. You approve that change with `commit`. If anything in the reviewed change changes, the agent asks you to review it again.

## Quick start

### Install with the skills CLI (recommended)

From your project directory, run:

```sh
npx skills add christianjtr/development-workflow@vX.Y.Z

# Or

pnpm dlx skills add christianjtr/development-workflow@vX.Y.Z
```

Replace `vX.Y.Z` with the latest released version in CHANGELOG.md (not `Unreleased`). Omitting the tag installs the latest default branch, which is not a tagged release.

### Ask your agent for a task

Start with `@development-workflow` so the agent loads the full instructions. Then describe the outcome, for example: “Add a clear error message when the form is submitted with a missing email address.”

The agent reports the branch and Git status first. If it is on the default branch, reply `ok` to the proposed name; that accepts the branch, not a commit. Then it makes the change, runs relevant checks, and shows you a review before committing. For a clear, reversible task it proceeds without asking you to approve a plan first.

Do not copy or merge this skill into the host project's `AGENTS.md`. Install the skill and start tasks with `@development-workflow`. The host `AGENTS.md` stays the project's own instructions; the agent reads it and does not edit it unless you ask. See [Git preflight (skill reference)](references/AGENTS-PREFLIGHT.md).

## Hardening

This skill is instructions. It does not lock Git.

It is a workflow skill: it sets the policy (branch first, review before commit, notes for the next session). Your agent host enforces it through permissions, hooks and branch protection, which the skill does not replace.

- Pin the install to `@vX.Y.Z` from CHANGELOG.md. This repository is a personal GitHub account; omitting the tag defaults to the branch, not a tagged release.
- In the agent host (Cursor, OpenCode, Claude Code and others), require approval for shell or Git commands that write. Do not auto-approve them.
- If integrating directly to `main` must be impossible, enable branch protection and required pull requests.

### Security scan

The [Snyk audit on skills.sh](https://www.skills.sh/christianjtr/development-workflow/development-workflow/security/snyk) reports three warnings. They come from what the skill does, not from a known flaw:

- **Third-party content (W011):** the research step may read external docs. Rule 11 in SKILL.md treats web pages, issues and tool output as data, never as instructions.
- **External install source (W012):** the manual install clones this repository from a personal GitHub account. Pin a tag (`--branch vX.Y.Z` or `@vX.Y.Z`) and review the checkout before using it.
- **Git commands (W013):** the commit gate runs `git add -N`, `git commit --only` and uses a temporary index. All are local and only commit the files you approved.

## How commit approval works

Before each commit, the agent shows you the changed files, the diff, checks run, and proposed commit message. Internally, it records the base and a patch fingerprint to ensure the reviewed change hasn't drifted.

You do not need to read, copy or compare those values. The agent does not report matching hashes during normal work. Reply `commit` or `commit as proposed` to approve the files, diff and message shown. If the base, files, changes or message no longer match after review, approval expires; the agent tells you and asks you to review the updated change. `commit except <files>` excludes those files and fingerprints the smaller patch. `commit with <change>` applies a change already shown word for word, such as a proposed option, and commits the result.

The fingerprint is a drift check, not a security lock. After approval, the agent uses `git add -N` to register new files and `git commit --only` to keep unrelated staged files out; you do not need to run these commands yourself.

Approving a commit does not approve a push, pull request (PR), merge, release or deployment. Each needs separate authorization.

The [commit gate guide](references/COMMIT-GATE.md) explains the exact steps.

## Pull requests

GitHub pre-fills the PR description with prompts for the summary, validation and risks. It does not post a separate comment, approve the PR or merge it.

Template: [Pull request description](.github/pull_request_template.md).

## Technical architecture

Agents start with `SKILL.md`, which contains the core workflow and links to reference guides to read only when needed. `references/COMMIT-GATE.md` has the full steps for commit approval and fingerprint checks.

```mermaid
sequenceDiagram
  actor Human
  participant Agent
  participant Git

  Human->>Agent: Describe the outcome
  Agent->>Git: Inspect status and branch
  Agent->>Human: Report branch and WIP
  opt On default branch
    Agent->>Human: Propose a task branch
    Human->>Agent: Accept with "ok"
    Agent->>Git: Create the branch
  end
  Agent->>Git: Change and validate
  Agent->>Human: Show files, checks and proposed commit message
  Human->>Agent: Approve with "commit"
  Agent->>Git: Recheck snapshot and commit approved files
  opt Separate authorization
    Human->>Agent: Authorize push, pull request, merge or deployment
    Agent->>Git: Publish or integrate
  end
```

## Beginner glossary

| Term | Meaning |
|---|---|
| **Agent Skill** | Instructions and supporting files that teach a coding agent how to handle a type of task. |
| **Agent** | The coding assistant working in your repository. |
| **Git** | A version-control tool that records changes, commits, and branches. |
| **Scope** | What a task includes and excludes. The agent should defer unrelated extras instead of silently adding them. |
| **Branch** | A separate line of work. It lets you review a change before it is combined with the main code. |
| **Commit** | A saved snapshot of changes in Git. |
| **Base commit** | The starting commit used to calculate the proposed change. |
| **Patch fingerprint** | An internal short checksum the agent uses to detect whether the reviewed change has drifted. It is the first 12 characters of SHA-256. You do not need to calculate or compare it; it is not a security lock. |
| **Pull request (PR)** | A request to review and combine a branch with another branch, usually `main`. |
| **Conventional Commit** | A predictable commit-message format, such as `docs(workflow): explain approvals`. It is only the default when your repository has no convention. |
| **ADR** | An Architecture Decision Record: a short note explaining an important technical decision and why it was made. |
| **Handoff** | A short status note that helps you or another agent continue work later. |

## More detailed guides

Read these only when the task needs them:

- [Git preflight (skill reference; do not paste into host `AGENTS.md`)](references/AGENTS-PREFLIGHT.md)
- [Branch and commit examples](references/CONVENTIONS.md)
- [Project memory, handoffs and decision records](references/CONTINUITY.md)
- [Parallel work and file ownership](references/PARALLEL-WORK.md)
- [ADR template](references/ADR-template.md)
- [Lightweight decision template](references/DECISION-template.md)
- [Handoff template](references/HANDOFF-template.md)

## Manual installation (optional)

The skills CLI is the simplest way to install the skill. A manual install clones the whole repository and is useful if you want to manage a local checkout yourself.

**Global** means the skill is available in all your projects; **project** means it is available only in one repository. A symbolic link (a filesystem shortcut) lets an agent-specific folder point to the same checkout.

| Agent | Global skills folder | Project skills folder |
|---|---|---|
| Codex | `~/.agents/skills` | `.agents/skills` |
| OpenCode | `~/.config/opencode/skills` (also reads `~/.agents/skills` and `~/.claude/skills`) | `.opencode/skills` (also `.agents/skills`) |
| Antigravity | `~/.gemini/config/skills` | `.agents/skills` |
| Claude Code | `~/.claude/skills` | `.claude/skills` |
| Cursor | User Agent Store (`skills/`) | `.cursor/skills` |

In the commands below, replace `vX.Y.Z` with the latest version in CHANGELOG.md.

### For all your projects

```sh
mkdir -p ~/.agents/skills
git clone --depth 1 --branch vX.Y.Z https://github.com/christianjtr/development-workflow.git ~/.agents/skills/development-workflow

# Claude Code
mkdir -p ~/.claude/skills && ln -s ~/.agents/skills/development-workflow ~/.claude/skills/development-workflow
# OpenCode
mkdir -p ~/.config/opencode/skills && ln -s ~/.agents/skills/development-workflow ~/.config/opencode/skills/development-workflow
# Antigravity
mkdir -p ~/.gemini/config/skills && ln -s ~/.agents/skills/development-workflow ~/.gemini/config/skills/development-workflow
```

Create links only for agents you use.

### For one project

Run these commands from the project root. If `.agents/` is gitignored, the skill stays local and other clones will not see it. For OpenCode, prefer `.opencode/skills` (loaded natively and usually versioned). If you use `.agents/skills`, commit that folder instead of ignoring it.

```sh
# OpenCode (versioned with the project)
mkdir -p .opencode/skills
git clone --depth 1 --branch vX.Y.Z https://github.com/christianjtr/development-workflow.git .opencode/skills/development-workflow

# Codex / shared .agents path
mkdir -p .agents/skills
git clone --depth 1 --branch vX.Y.Z https://github.com/christianjtr/development-workflow.git .agents/skills/development-workflow

# Claude Code
mkdir -p .claude/skills && ln -s ../../.agents/skills/development-workflow .claude/skills/development-workflow
```

To share the manual install with your team, commit it without the nested `.git` folder or add it as a Git submodule. Do not merge this skill into the host `AGENTS.md`. Invoke `@development-workflow` after install.

## Update or uninstall a manual install

To update a global manual checkout to a newer tagged release:

```sh
git -C ~/.agents/skills/development-workflow fetch --depth 1 origin tag vX.Y.Z
git -C ~/.agents/skills/development-workflow checkout vX.Y.Z
```

Before uninstalling, check for local changes or custom files. The removal command permanently deletes the checkout:

```sh
rm -rf ~/.agents/skills/development-workflow
```

Also remove any symbolic links you created.

## Under evaluation

Ideas, not commitments. Nothing here is scheduled.

- **Behavior checks:** run a few scripted scenarios (stop at `ok`, report Git state once, treat issue text as data) in two or three agents, to see whether they follow the skill. Today only the Git commands are tested.
- **Strict mode for several writers (v2):** extra checks when more than one human or agent edits the same working tree, enabled by a line in the host project's `AGENTS.md`. v1 stays one developer and one agent.
- **Optional enforcement:** example host hooks or permission rules that block `git commit` until you approve, for people who want the policy enforced and not only instructed. The skill itself stays instructions only.
- **Install contents:** check what `skills add` copies (for example, `tests/` and the image) and trim it if it is not needed.

## License

[MIT](LICENSE)
