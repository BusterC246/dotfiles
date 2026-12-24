#!/bin/sh
# Sourced by Bash and Zsh. Keep this path silent and free of filesystem writes.
_shell_env_dir="${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.d"
for _module in 00-xdg 10-path 20-applications 30-development 40-desktop; do
  if [ ! -r "$_shell_env_dir/$_module.sh" ]; then
    printf 'Missing shell module: %s/%s.sh; rerun ./sync.sh shell\n' "$_shell_env_dir" "$_module" >&2
    unset _module _shell_env_dir
    return 1
  fi
  # shellcheck disable=SC1090
  . "$_shell_env_dir/$_module.sh"
done
unset _module
if [ -r "$_shell_env_dir/90-local.sh" ]; then
  . "$_shell_env_dir/90-local.sh"
fi
unset _shell_env_dir
