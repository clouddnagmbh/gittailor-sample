#!/usr/bin/env bash
# Creates the states of this sample that cannot be pushed to a remote:
# stash, linked worktree, ahead and gone branches, staged and unstaged hunks,
# untracked files, git-flow keys, stack metadata, optionally a stopped merge.
# Only touches the clone it runs in. Run once, right after cloning.
set -euo pipefail

CONFLICT=0
[ "${1:-}" = "--conflict" ] && CONFLICT=1

git rev-parse --git-dir >/dev/null 2>&1 || { echo "not inside a git clone" >&2; exit 1; }
cd "$(git rev-parse --show-toplevel)"
[ -f .gittailor.yml ] || { echo "run this inside the gittailor-sample clone" >&2; exit 1; }
[ -z "$(git status --porcelain)" ] || { echo "working tree is not clean, aborting" >&2; exit 1; }
git remote get-url origin >/dev/null 2>&1 || { echo "no origin remote" >&2; exit 1; }
[ ! -e "$(git rev-parse --git-dir)/gittailor/sample-done" ] || { echo "already applied" >&2; exit 1; }

# A commit identity only for this script, if the machine has none.
if [ -z "$(git config user.email || true)" ]; then
  export GIT_AUTHOR_NAME="Sample User" GIT_COMMITTER_NAME="Sample User"
  export GIT_AUTHOR_EMAIL="sample@example.org" GIT_COMMITTER_EMAIL="sample@example.org"
fi

git fetch -q origin
git switch -q main

echo "- git-flow keys and stack metadata"
git config gitflow.branch.master main
git config gitflow.branch.develop develop
git config gitflow.prefix.feature feature/
git config gitflow.prefix.bugfix bugfix/
git config gitflow.prefix.release release/
git config gitflow.prefix.hotfix hotfix/
git config gitflow.prefix.support support/
git config gitflow.prefix.versiontag v
mkdir -p .git/gittailor
prev=develop
for b in stack/inventory-model stack/inventory-service stack/inventory-ui; do
  git branch -q --track "$b" "origin/$b" 2>/dev/null || true
  git config -f .git/gittailor/config "stack.$b.parent" "$prev"
  git config -f .git/gittailor/config "stack.$b.base" "$(git rev-parse -q --verify "$prev^{commit}" || git rev-parse "origin/$prev")"
  prev="$b"
done

echo "- stash"
perl -pi -e 's/^1\. Install Node\.js 20\./1. Install Node.js 20 or newer./' docs/guide/getting-started.md
printf '\n4. (draft) Explain seeding.\n' >> docs/guide/getting-started.md
git stash push -q -m "wip: rewrite the getting-started guide"

echo "- develop ahead of origin/develop (2 local commits)"
git switch -q -c develop --track origin/develop
printf '\nLocal note: run the tests before pushing.\n' >> docs/guide/getting-started.md
git commit -q -am "docs: remind contributors to run the tests"
printf '\n- Local idea: show the author photo.\n' >> docs/architecture.md
git commit -q -am "docs: collect a local idea"

echo "- branch whose upstream is gone"
git branch -q feature/shipped-already origin/main
sha="$(git rev-parse origin/main)"
git update-ref refs/remotes/origin/feature/shipped-already "$sha"
git config branch.feature/shipped-already.remote origin
git config branch.feature/shipped-already.merge refs/heads/feature/shipped-already
git update-ref -d refs/remotes/origin/feature/shipped-already

echo "- linked worktree for hotfix/1.2.1 in .worktrees/hotfix"
mkdir -p .git/info
grep -qx '.worktrees/' .git/info/exclude 2>/dev/null || echo '.worktrees/' >> .git/info/exclude
git worktree add -q --track -b hotfix/1.2.1 .worktrees/hotfix origin/hotfix/1.2.1

git switch -q main
if [ "$CONFLICT" = 1 ]; then
  echo "- merge that stops in a conflict (origin/feature/rename-fields)"
  git merge --no-commit --no-ff origin/feature/rename-fields >/dev/null 2>&1 || true
fi

echo "- partly staged changes in src/catalog.js, untracked files"
perl -pi -e 's/^\/\/ In-memory catalog of books\./\/\/ In-memory catalog of books (sample data only)./' src/catalog.js
git add src/catalog.js
perl -pi -e 's/^function searchByTitle\(query\) \{/function searchByTitle(query) {\n  \/\/ Case-insensitive on purpose./' src/catalog.js
printf '\nfunction countBooks() {\n  return books.length;\n}\n\nmodule.exports.countBooks = countBooks;\n' >> src/catalog.js
perl -pi -e 's/^  level: info/  level: warn/' config/app.yaml
printf '# Release notes draft\n\n- nothing yet\n' > docs/release-notes-draft.md
git add docs/release-notes-draft.md
mkdir -p drafts
printf 'ideas:\n- gift cards\n- audio books\n' > drafts/ideas.txt
printf 'scratch\n' > notes.local.md

date -u +%Y-%m-%dT%H:%M:%SZ > "$(git rev-parse --git-dir)/gittailor/sample-done"
echo
echo "Done. Try: git status, git stash list, git worktree list, git branch -vv"
