#!/bin/sh
# Exercise only tracked modules, never the developer's local overrides.
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT INT TERM
home="$tmp/home"
mkdir -p "$tmp/shell/env.d" "$home/.config" "$tmp/bin"
cp shell/.config/shell/*.sh "$tmp/shell/"
cp shell/.config/shell/env.d/[0-4]*.sh "$tmp/shell/env.d/"
ln -s "$tmp/shell" "$home/.config/shell"
cp bash/.bashrc bash/.bash_login zsh/.zshenv "$home/"
mkdir "$home/.config/zsh"
cp -P zsh/.config/zsh/.zshenv zsh/.config/zsh/.zshrc zsh/.config/zsh/.zprofile "$home/.config/zsh/"
printf '%s\n' '#!/bin/sh' 'echo "export MOCK_KEYCHAIN=started"' > "$tmp/bin/keychain"
chmod +x "$tmp/bin/keychain"

clean() {
  env -i HOME="$home" PATH="$tmp/bin:/usr/bin:/bin" TERM=dumb XDG_RUNTIME_DIR="$tmp" "$@"
}

for interpreter in sh bash zsh; do
  clean "$interpreter" -e <<'CHECK'
  . "$HOME/.config/shell/env.sh"
  test "$XDG_CONFIG_HOME" = "$HOME/.config"
  test "$XDG_DATA_HOME" = "$HOME/.local/share"
  test "$OPENCODE_CONFIG" = "$XDG_CONFIG_HOME/opencode/opencode.jsonc"
  test -z "${LIBVA_DRIVER_NAME:-}${RUSTICL_ENABLE:-}${VDPAU_DRIVER:-}"
  test ! -e "$XDG_DATA_HOME"
  test ! -e "$XDG_CACHE_HOME"
  test ! -e "$XDG_STATE_HOME"
  test -n "$_JAVA_OPTIONS"
  test -n "$MAVEN_OPTS"
  before="$PATH|$_JAVA_OPTIONS|$MAVEN_OPTS"
  . "$XDG_CONFIG_HOME/shell/interactive.sh"
  test "$MOCK_KEYCHAIN" = started
  unset MOCK_KEYCHAIN
  printf '%s\n' 'export LOCAL_PROBE=loaded' > "$XDG_CONFIG_HOME/shell/env.d/90-local.sh"
  shell_reload
  test "$LOCAL_PROBE" = loaded
  test -z "${MOCK_KEYCHAIN:-}"
  test "$before" = "$PATH|$_JAVA_OPTIONS|$MAVEN_OPTS"
CHECK
  rm "$tmp/shell/env.d/90-local.sh"
  clean XDG_CONFIG_HOME="$tmp" XDG_DATA_HOME="$tmp/custom data" "$interpreter" -e <<'CHECK'
  . "$XDG_CONFIG_HOME/shell/env.sh"
  test "$CARGO_HOME" = "$XDG_DATA_HOME/cargo"
  test "$ZDOTDIR" = "$XDG_CONFIG_HOME/zsh"
CHECK
  echo "OK: $interpreter defaults, overrides and reload"
done

# Zsh uses a different startup path when it inherits ZDOTDIR.
# Only the child shell should expand the probes.
# shellcheck disable=SC2016
{
  echo 'export LOAD_COUNT=$((${LOAD_COUNT:-0} + 1))' > "$tmp/shell/env.d/90-local.sh"
  clean zsh -c 'test "$LOAD_COUNT" = 1 && exec zsh -c "$1"' zsh 'test "$LOAD_COUNT" = 2'
  probe='test "$LOAD_COUNT" = 1 && test "$MOCK_KEYCHAIN" = started'
  clean bash --noprofile --rcfile "$home/.bashrc" -ic "$probe" </dev/null
  clean zsh -ic "$probe" </dev/null
}
echo 'OK: nested Zsh and interactive startup'
