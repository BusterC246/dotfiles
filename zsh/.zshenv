if [[ -r ${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh ]]; then
  source "${XDG_CONFIG_HOME:-$HOME/.config}/shell/env.sh"
fi
