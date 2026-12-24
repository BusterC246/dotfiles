#!/bin/sh
path_append() {
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="${PATH:+$PATH:}$1" ;;
  esac
}

[ -d /opt/idea-community/bin ] && path_append /opt/idea-community/bin
path_append "$XDG_DATA_HOME/nvim/mason/bin"
path_append "$XDG_DATA_HOME/cargo/bin"
path_append "$XDG_DATA_HOME/go/bin"
path_append "$HOME/.bun/bin"
# Keep local executables ahead of system packages, once per PATH.
for _bin in "$HOME/.opencode/bin" "$HOME/.local/bin"; do
  case ":$PATH:" in
    *":$_bin:"*) ;;
    *) PATH="$_bin${PATH:+:$PATH}" ;;
  esac
done
unset _bin
export PATH

unset -f path_append
