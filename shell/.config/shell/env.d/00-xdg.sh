#!/bin/sh
: "${XDG_CACHE_HOME:="$HOME/.cache"}"
: "${XDG_CONFIG_HOME:="$HOME/.config"}"
: "${XDG_DATA_HOME:="$HOME/.local/share"}"
: "${XDG_STATE_HOME:="$HOME/.local/state"}"
export XDG_CACHE_HOME XDG_CONFIG_HOME XDG_DATA_HOME XDG_STATE_HOME

if [ -z "${XDG_RUNTIME_DIR:-}" ]; then
  _xdg_rt="/run/user/$(id -u)"
  if [ -d "$_xdg_rt" ] && [ -w "$_xdg_rt" ]; then
    XDG_RUNTIME_DIR="$_xdg_rt"
    export XDG_RUNTIME_DIR
  fi
  unset _xdg_rt
fi

XDG_PICTURES_DIR="${XDG_PICTURES_DIR:-"$HOME/Pictures"}"
if [ -r "$XDG_CONFIG_HOME/user-dirs.dirs" ]; then
  . "$XDG_CONFIG_HOME/user-dirs.dirs"
fi
export XDG_PICTURES_DIR

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
