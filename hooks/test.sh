#!/usr/bin/env bash
# Does the guard stop what it should, through real git with hooks.config
# installed, and let the rest through? Runs in a scratch HOME; needs git 2.54+.
#
#   hooks/test.sh
#
# The fake credentials are built at run time, so this file holds none and
# commits through the guard it tests.
set -euo pipefail

HOOKS=$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT

export HOME="$T/home" GIT_CONFIG_NOSYSTEM=1
unset GIT_CONFIG_GLOBAL XDG_CONFIG_HOME
mkdir -p "$HOME/.config/git"
ln -s "$HOOKS" "$HOME/.config/git/hooks"
ln -s "$HOOKS/hooks.config" "$HOME/.config/git/hooks.config"
cat >"$HOME/.gitconfig" <<'EOF'
[user]
	name = test
	email = test@example.com
[init]
	defaultBranch = main
[include]
	path = ~/.config/git/hooks.config
EOF

pass=0 fail=0
ok() { echo "ok    $1"; pass=$((pass + 1)); }
bad() { echo "FAIL  $1"; fail=$((fail + 1)); }

# Fresh repository with a bare remote, one clean commit pushed.
repo() {
  rm -rf "$T/r" "$T/remote.git"
  git init -q --bare "$T/remote.git"
  git init -q "$T/r"
  cd "$T/r"
  git remote add origin "$T/remote.git"
  echo hello >README
  git add README && git commit -qm init && git push -q origin main 2>/dev/null
}

# expect_commit pass|block NAME FILE CONTENT
expect_commit() {
  local want=$1 name=$2
  mkdir -p "$(dirname "$3")"
  printf '%s\n' "$4" >"$3"
  git add -- "$3"
  if git commit -qm "$name" >"$T/out" 2>&1; then got=pass; else got=block; fi
  if [[ $got == "$want" ]]; then ok "$name"; else bad "$name ($got)"; cat "$T/out"; fi
  git reset -q --hard HEAD
}

a24=$(printf 'A%.0s' {1..24})
a36=$(printf 'a%.0s' {1..36})

repo
expect_commit pass  "plain text passes"               notes.md "nothing to see"
expect_commit block ".env is blocked"                 app/.env "PORT=1"
expect_commit pass  ".env.example passes"             .env.example "PORT="
expect_commit block "private key file is blocked"     deploy/id_ed25519 "x"
expect_commit block "upper-case env key is blocked"   run.sh "ANTHROPIC_API_KEY=$a24"
expect_commit block "JSON api_key is blocked"         c.json "{\"api_key\": \"$a24\"}"
expect_commit block "GitHub token is blocked"         t.txt "ghp_$a36"
expect_commit block "armored key is blocked"          k.txt "-----BEGIN OPENSSH PRIVATE KEY""-----"
expect_commit pass  "prose about tokens passes"       doc.md "put your token in ~/.netrc"
expect_commit pass  "guard:allow passes"              t.txt "ghp_$a36 # guard:allow: revoked, a test fixture"

# The finding names the line and never prints the credential.
printf 'ghp_%s\n' "$a36" >leak.txt && git add leak.txt
git commit -qm leak >"$T/out" 2>&1 || true
if grep -q 'leak.txt:1' "$T/out" && ! grep -q "$a36" "$T/out"; then
  ok "finding names the line, not the text"
else
  bad "finding names the line, not the text"; cat "$T/out"
fi
git reset -q --hard HEAD

# A commit that skipped its hook is still stopped at the push.
printf 'ghp_%s\n' "$a36" >leak.txt && git add leak.txt
git commit -q --no-verify -m leak
if git push -q origin main >"$T/out" 2>&1; then bad "push stops a --no-verify commit"; else ok "push stops a --no-verify commit"; fi
if git push -q --no-verify origin main >/dev/null 2>&1; then ok "push --no-verify gets through"; else bad "push --no-verify gets through"; fi

# The repository's own hook still runs: config hooks add to it.
repo
mkdir -p .githooks
printf '#!/bin/sh\ntouch "%s/own-hook-ran"\n' "$T" >.githooks/pre-commit
chmod +x .githooks/pre-commit
git config core.hooksPath .githooks
expect_commit pass "own hook and guard both run" notes.md "fine"
if [[ -f "$T/own-hook-ran" ]]; then ok "repository's own hook ran"; else bad "repository's own hook ran"; fi

# A secret in a commit message is caught too.
repo
echo fine >notes.md && git add notes.md
if git commit -qm "deploy with ghp_$a36" >/dev/null 2>&1; then bad "secret in a message is blocked"; else ok "secret in a message is blocked"; fi
git reset -q --hard HEAD

# Private terms: checked only where the repository is public.
export XDG_CACHE_HOME="$T/cache"
mkdir -p "$HOME/.config/git/private-terms.d" "$XDG_CACHE_HOME/git-guard"
printf '# a client\nWidgetCo\nAcme Corp\n' >"$HOME/.config/git/private-terms.d/test"

repo
git config guard.public true
expect_commit block "term in a public repo is blocked"  notes.md "notes from the widgetco call"
expect_commit block "two-word term is blocked"          notes.md "ACME CORP said yes"
expect_commit pass  "term inside a longer word passes"  notes.md "widgetcostume"
expect_commit block "term in a file name is blocked"    clients/widgetco.md "x"
echo fine >notes.md && git add notes.md
if git commit -qm "Ship it for WidgetCo" >/dev/null 2>&1; then bad "term in a message is blocked"; else ok "term in a message is blocked"; fi
git reset -q --hard HEAD
echo fine >notes.md && git add notes.md && git commit -q --no-verify -m "Ship it for WidgetCo"
if git push -q origin main >/dev/null 2>&1; then bad "push stops a term in a message"; else ok "push stops a term in a message"; fi

git config guard.public false
expect_commit pass "term in a private repo passes" notes.md "notes from the widgetco call"

# Without the setting, GitHub's answer decides; the cache stands in for it.
git config --unset guard.public
expect_commit pass "remote not on GitHub counts as private" notes.md "widgetco"
git remote set-url origin git@github.com:someone/thing.git
echo private >"$XDG_CACHE_HOME/git-guard/someone@thing"
expect_commit pass  "GitHub says private: passes" notes.md "widgetco, again"
echo public >"$XDG_CACHE_HOME/git-guard/someone@thing"
expect_commit block "GitHub says public: blocked" notes.md "widgetco, once more"

# A missing list stops the guard instead of passing everything.
cp -r "$HOOKS" "$T/broken" && rm "$T/broken/secret-content"
if "$T/broken/guard" pre-commit >/dev/null 2>&1; then bad "missing list refuses"; else ok "missing list refuses"; fi

echo "$pass passed, $fail failed"
(( fail == 0 ))
