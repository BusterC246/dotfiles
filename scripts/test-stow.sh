#!/bin/sh

# test-stow.sh — prove that stowing this repo cannot litter $HOME.
#
# Stows every package into a throwaway home directory and fails if anything
# outside the dotfile namespace appears. This is the regression test for the
# bug where `.github` and `scripts` were treated as packages and dropped
# ISSUE_TEMPLATE, workflows, dependabot.yml, validate-jsonc.mjs and friends
# straight into the user's home directory.

set -eu

REPO_DIR=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
TMP_HOME=$(mktemp -d)
FIXTURE=$(mktemp -d)
trap 'rm -rf "$TMP_HOME" "$FIXTURE"' EXIT INT TERM

HOME="$TMP_HOME"
export HOME

cd "$REPO_DIR"

# Check login defaults without inheriting the running desktop's environment.
mkdir -p "$FIXTURE/login/.config/shell/env.d"
cp shell/.config/shell/env.sh "$FIXTURE/login/.config/shell/"
cp shell/.config/shell/env.d/[0-4]*.sh "$FIXTURE/login/.config/shell/env.d/"
env -i HOME="$FIXTURE/login" PATH="$PATH" XDG_RUNTIME_DIR="$FIXTURE" sh -e <<'CURSOR_TEST'
  . "$HOME/.config/shell/env.sh"
  test "${XCURSOR_PATH%%:*}" = "$HOME/.local/share/icons"
  case ":$XCURSOR_PATH:" in *:/usr/share/icons:*) ;; *) exit 1 ;; esac
  test ! -e "$HOME/.icons"
  test ! -e "$HOME/.cursors"
  XDG_DATA_HOME="$HOME/custom data"
  unset XCURSOR_PATH
  . "$HOME/.config/shell/env.sh"
  test "${XCURSOR_PATH%%:*}" = "$XDG_DATA_HOME/icons"
  XCURSOR_PATH=/custom/icons
  . "$HOME/.config/shell/env.sh"
  test "$XCURSOR_PATH" = /custom/icons
CURSOR_TEST
env -i HOME="$FIXTURE/login" PATH="$PATH" ./scripts/setup-shell.sh
test -d "$FIXTURE/login/.local/state/zsh"
test -d "$FIXTURE/login/.cache/npm"

# Exercise Git configuration writes against a real disposable repository.
git init -q --bare "$FIXTURE/git"
export GIT_DIR="$FIXTURE/git"
git config --local core.hooksPath custom-hooks
cp "$GIT_DIR/config" "$FIXTURE/before"
./sync.sh --simulate zsh >/dev/null
if [ -e "$HOME/.zshenv" ] || [ -L "$HOME/.zshenv" ]; then
  echo "FAIL: simulation installed .zshenv" >&2
  exit 1
fi
cmp "$FIXTURE/before" "$GIT_DIR/config"

# A valid package must still fail when the target conflicts.
printf '%s\n' local > "$HOME/.zshenv"
if ./sync.sh check zsh >/dev/null 2>&1; then
  echo "FAIL: check masked a real Stow conflict" >&2
  exit 1
fi
grep -qx local "$HOME/.zshenv"
rm "$HOME/.zshenv"
./sync.sh check zsh >/dev/null
printf 'OK: simulation and conflict checks preserve user files and Git settings\n'

echo "Stowing every package into $TMP_HOME..."
./sync.sh >/dev/null
cmp "$FIXTURE/before" "$GIT_DIR/config"

leaks=$(find "$TMP_HOME" -mindepth 1 -maxdepth 1 ! -name '.*' ! -name 'hypr.sh' -print)
if [ -n "$leaks" ]; then
  printf 'FAIL: non-dot entries were linked into the home directory:\n%s\n' "$leaks"
  exit 1
fi

for leaked in ISSUE_TEMPLATE workflows dependabot.yml PULL_REQUEST_TEMPLATE.md validate-jsonc.mjs; do
  if [ -e "$TMP_HOME/$leaked" ] || [ -L "$TMP_HOME/$leaked" ]; then
    printf 'FAIL: %s was stowed into the home directory\n' "$leaked"
    exit 1
  fi
done

# hypr.sh is the one deliberate non-dot link: it has always been ~/hypr.sh.
if [ ! -e "$TMP_HOME/hypr.sh" ]; then
  echo "FAIL: expected hypr.sh to be linked into the home directory"
  exit 1
fi

# A package that silently stopped being detected would hide its files, so make
# sure the packages we expect are actually linked.
for expected in .config/hypr .config/opencode .zshenv; do
  if [ ! -e "$TMP_HOME/$expected" ]; then
    printf 'FAIL: expected %s to be linked into the home directory\n' "$expected"
    exit 1
  fi
done

count=$(find "$TMP_HOME" -mindepth 1 -maxdepth 1 | wc -l)
printf 'OK: %s dot-paths linked into the home directory, nothing leaked\n' "$count"

# The guard must also reject a package that would leak, and must reject a
# directory that has nothing to link into $HOME.
mkdir -p "$FIXTURE/bad/.config" "$FIXTURE/tooling"
: > "$FIXTURE/bad/README.md"
: > "$FIXTURE/tooling/run.sh"
(
  cd "$FIXTURE" || exit 1
  . "$REPO_DIR/scripts/stow-lib.sh"

  is_stow_package bad || {
    echo "FAIL: package with a dot-entry was not detected"
    exit 1
  }
  if is_stow_package tooling; then
    echo "FAIL: directory without dot-entries was treated as a package"
    exit 1
  fi
  if check_package_layout bad 2>/dev/null; then
    echo "FAIL: package with a non-dot entry was accepted"
    exit 1
  fi
)

printf 'OK: guard rejects leaking packages and non-packages\n'

# Unsafe legacy hooks must not be reintroduced.
for hook in post-commit pre-push post-push; do
  if [ -e ".githooks/$hook" ]; then
    echo "FAIL: obsolete $hook hook" >&2
    exit 1
  fi
done
test -x .githooks/pre-commit
