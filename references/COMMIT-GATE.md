# Commit approval gate

Use this reference before presenting a commit review and before every commit. It assumes one developer and one agent in a local repository; the human is the reviewer.

The fingerprint is the agent's self-check that the commit equals what the user reviewed. It catches drift (an edit, a rebase, an extra file) between review and commit. This gate is procedural, not a technical block: an agent that ignores it can still commit. Use the agent's tool permissions if you need hard enforcement. These commands only touch the current repository's index and a temporary file; they never change git config, hooks or remotes.

## 1. Prepare the review

After implementation and validation:

1. Run `git status` and identify all modified, deleted and untracked files.
2. Inspect the full diff, including new files (an ordinary diff does not show untracked files).
3. Separate current-task changes from pre-existing user changes. If a file contains both, stop and ask; do not commit the mix.
4. Check for secrets, unrelated edits and generated artifacts. Do not print secret values.
5. If required checks for this change are `failed` or `not run`, say so in the review. Do not treat the snapshot as ready for `commit` until those checks pass or the user explicitly accepts the risk.
6. Build the review snapshot:
   - **Base:** `git rev-parse HEAD`. In a repository with no commits, the base is the empty tree, `git hash-object -t tree /dev/null`.
   - **Fingerprint:** run the command in Section 4 on the selected files.
   - **Message:** the exact proposed commit message, including any trailer lines (such as `Co-Authored-By`) the agent or a hook will append.
7. Present a short review: branch, `git diff --stat`, every changed, created and deleted file with its purpose, validation actually run, and the exact proposed message. The user reviews the files and diff, not the base SHA or fingerprint; keep those as internal verification state. Do not report matching values during normal work. The full diff belongs in the user's editor, not in chat.

Then stop. Do not stage, commit, amend, rebase, merge or push while waiting. Keep the snapshot in the current review context, not in a persistent approval file. Do not ask the user to read, copy or compare the base SHA or fingerprint.

## 2. Approval vocabulary

- `commit` / `commit as proposed`: if the reviewed files, diff and message are on screen and the matching internal snapshot is available, commit that set. Otherwise present the review again and stop; that is not approval.
- `commit except <files>`: drop those files, recompute the fingerprint on the remaining files, and commit that new snapshot. Do not keep the old fingerprint. Do not wait for a second `commit`.
- `split`: more than one commit; do not make a single commit. Present a review for each.
- `changes requested: …`: do not commit.
- `ok`, `lgtm`, `sigue`, `go ahead`: **not** commit approval. They only accept a proposed branch in Preflight.

## 3. After approval

The approved files are the reviewed set, minus any `commit except` files.

1. If any approved file mixes pre-existing user edits with this task, stop and ask.
2. Recompute the fingerprint on the approved files. Confirm it equals the approved fingerprint, the base is unchanged, and the message is unchanged.
3. If any part differs (including after an amend, rebase or post-approval edit), the approval expires. Permission to amend or rebase does not approve the resulting snapshot. Tell the user there is a mismatch, present the updated review, and get a new approval; include hash details only if they help explain it.
4. Register new (untracked) files, then commit only the approved files:

   ```sh
   git add -N -- <new files>   # skip when there are none
   git commit -m "<approved message>" --only -- <approved files>
   ```

   `git commit --only` rejects untracked paths, so `git add -N` (intent to add) records them without content. Do not run `git add` with content and do not run `git commit` without paths: other staged files would be included. With `--only`, the rest of the index stays as it was.
5. Verify:
   - Check that the commit's parent SHA equals the approved base. For the first commit, use the empty-tree SHA instead: `git rev-parse -q --verify HEAD^ || git hash-object -t tree /dev/null`. Its output must equal the approved base.
   - `git diff --binary --no-color --no-ext-diff <base> HEAD | openssl dgst -sha256 -r | cut -c1-12` equals the approved fingerprint. This also works for the first commit when `<base>` is the empty-tree hash. Do not hash `git show`; its header differs.
   - `git log -1 --format=%B` equals the approved message.

   If any part differs, do not push; tell the user there is a mismatch, present the updated review and get a new approval.
6. Report the commit hash. Do not write it into `HANDOFF.md`. Update `HANDOFF.md` only when pausing, blocked or when operational state changed, and treat that edit as a new change.

Approval applies only to the reviewed snapshot, not to a branch. A rebase onto a new base changes the snapshot even if the branch name stays the same. Push, merge, release and deployment need separate authorization; a specific user request or standing instruction counts.

## 4. Fingerprint command

Hash the exact candidate patch without touching the real index. It covers modified, deleted, binary and untracked files, and leaves out changes that are not selected.

```sh
base=$(git rev-parse -q --verify HEAD || git hash-object -t tree /dev/null)
idx=$(mktemp)
GIT_INDEX_FILE=$idx git read-tree "$base"
GIT_INDEX_FILE=$idx git add -A -- <selected files>
GIT_INDEX_FILE=$idx git diff --cached --binary --no-color --no-ext-diff "$base" | openssl dgst -sha256 -r | cut -c1-12
rm -f "$idx"
```

Run this command to calculate the fingerprint; do not guess or invent its output. If you cannot run it, do not claim that the snapshot matches. Only notify the user about the base or fingerprint when it does not match the approved snapshot.

The output is the fingerprint: the first 12 hex characters of the SHA-256. Use it internally to detect accidental drift; it is not a value the user needs to compare.

- Use a temporary index (`mktemp` + `git read-tree`). Do not copy `.git/index`; that path is wrong in a worktree.
- `-r` makes `openssl` print only the digest, the same way in OpenSSL and LibreSSL.
- Use the same command for the review, for `commit except`, and just before committing.
