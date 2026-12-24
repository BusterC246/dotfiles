#!/bin/sh
# Refresh shared settings without restarting keychain or shell plugins.
shell_reload() {
  . "${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh" || return 1
  . "$XDG_CONFIG_HOME/shell/aliases.sh"
  . "$XDG_CONFIG_HOME/shell/functions.sh"
}
