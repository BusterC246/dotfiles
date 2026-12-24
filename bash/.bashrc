#!/usr/bin/env bash
if [[ $- != *i* ]]; then
  # Shell is non-interactive. Be done now!
  return
fi

PS1="\[\e[92;1m\]\u@\h \[\e[94m\]\w \$\[\e[0m\] "

set -o vi

if [ -r "${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh" ]; then
  if . "${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh" && [ -r "$XDG_CONFIG_HOME/shell/interactive.sh" ]; then
    . "$XDG_CONFIG_HOME/shell/interactive.sh"
  fi
fi
