#!/usr/bin/env bash
# Replays references/COMMIT-GATE.md in a scratch repo. Fails if the review and post-commit fingerprints differ.
set -euo pipefail
gate="$(cd "$(dirname "$0")/.." && pwd)/references/COMMIT-GATE.md"

# Read the commands from the doc so this test cannot drift from it.
fp_cmd=$(awk '/^## 4\./{s=1} s&&/^```sh/{b=1;next} b&&/^```/{exit} b' "$gate" | sed 's/<selected files>/"$@"/')
verify_cmd=$(grep -o '`git diff [^`]*<base> HEAD[^`]*`' "$gate" | tr -d '`' | sed 's/<base>/"$base"/')
[ -n "$fp_cmd" ] && [ -n "$verify_cmd" ] || { echo "FAIL: commands not found in $gate"; exit 1; }

run() { # $1: git config key that changes diff prefixes
  local dir; dir=$(mktemp -d); trap 'rm -rf "$dir"' RETURN; cd "$dir"
  git init -q; git config user.email t@t; git config user.name t; git config "$1" true
  printf 'a\n' > keep.txt; printf 'x\n' > gone.txt; printf 'o\n' > other.txt
  git add .; git commit -qm init
  printf 'b\n' >> keep.txt; rm gone.txt; printf 'n\n' > new.txt; head -c 64 /dev/urandom > bin.dat
  printf 'u\n' >> other.txt; git add other.txt  # unrelated staged change must stay out
  local files=(keep.txt gone.txt new.txt bin.dat) base review after
  base=$(git rev-parse HEAD)
  review=$(bash -c "$fp_cmd" _ "${files[@]}")
  git add -N -- new.txt bin.dat
  git commit -qm msg --only -- "${files[@]}"
  after=$(base="$base" bash -c "$verify_cmd")
  [ "$review" = "$after" ] || { echo "FAIL ($1): review $review != commit $after"; exit 1; }
  [ "$(git rev-parse HEAD^)" = "$base" ] || { echo "FAIL ($1): parent is not base"; exit 1; }
  [ "$(git diff --cached --name-only)" = other.txt ] || { echo "FAIL ($1): unrelated staged file changed"; exit 1; }
  echo "ok ($1): $review"
}

run diff.mnemonicPrefix
run diff.noprefix
