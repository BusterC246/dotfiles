#!/bin/sh
# One-time setup for applications that need their XDG directories up front.
set -eu
repo=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
. "$repo/shell/.config/shell/env.d/00-xdg.sh"

mkdir -p \
  "$XDG_CACHE_HOME" \
  "$XDG_CACHE_HOME/bundle" \
  "$XDG_CACHE_HOME/npm" \
  "$XDG_CACHE_HOME/nuget" \
  "$XDG_CACHE_HOME/zsh" \
  "$XDG_CONFIG_HOME" \
  "$XDG_CONFIG_HOME/aws" \
  "$XDG_CONFIG_HOME/bundle" \
  "$XDG_CONFIG_HOME/docker" \
  "$XDG_CONFIG_HOME/git" \
  "$XDG_CONFIG_HOME/kube" \
  "$XDG_CONFIG_HOME/readline" \
  "$XDG_CONFIG_HOME/ripgrep" \
  "$XDG_CONFIG_HOME/wget" \
  "$XDG_DATA_HOME" \
  "$XDG_DATA_HOME/bundle" \
  "$XDG_DATA_HOME/cargo" \
  "$XDG_DATA_HOME/gradle" \
  "$XDG_DATA_HOME/maven" \
  "$XDG_DATA_HOME/nuget" \
  "$XDG_DATA_HOME/opam" \
  "$XDG_DATA_HOME/password-store" \
  "$XDG_DATA_HOME/rustup" \
  "$XDG_DATA_HOME/terminfo" \
  "$XDG_DATA_HOME/vscode" \
  "$XDG_DATA_HOME/wineprefixes/default" \
  "$XDG_STATE_HOME" \
  "$XDG_STATE_HOME/bash" \
  "$XDG_STATE_HOME/less" \
  "$XDG_STATE_HOME/openssl" \
  "$XDG_STATE_HOME/python" \
  "$XDG_STATE_HOME/redis" \
  "$XDG_STATE_HOME/sqlite" \
  "$XDG_STATE_HOME/zsh"
