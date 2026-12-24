#!/usr/bin/env sh
if command -v keychain >/dev/null 2>&1; then
  if [ -n "${XDG_RUNTIME_DIR:-}" ]; then
    eval "$(keychain --absolute --dir "$XDG_RUNTIME_DIR/keychain" --eval --quiet id_ed25519)"
  else
    eval "$(keychain --eval --quiet id_ed25519)"
  fi
fi

if [ -r "${XDG_CONFIG_HOME:-$HOME/.config}/shell/functions.sh" ]; then
  . "${XDG_CONFIG_HOME:-$HOME/.config}/shell/functions.sh"
fi
if [ -r "${XDG_CONFIG_HOME:-$HOME/.config}/shell/aliases.sh" ]; then
  . "${XDG_CONFIG_HOME:-$HOME/.config}/shell/aliases.sh"
fi
