#!/bin/sh
if [ -n "${XDG_RUNTIME_DIR:-}" ]; then
  alias keychain='keychain --absolute --dir "$XDG_RUNTIME_DIR/keychain"'
fi
alias ls='ls -F --group-directories-first --color=always'
alias mpa='mpv --no-audio-display'
alias mvn='mvn --settings "$XDG_CONFIG_HOME/maven/settings.xml"'
alias wget='wget --hsts-file="$XDG_CACHE_HOME/wget-hsts"'
alias xrdb='xrdb -load "$XDG_CONFIG_HOME/X11/xresources"'
alias yarn='yarn --use-yarnrc "$XDG_CONFIG_HOME/yarn/config"'
alias env-reload='shell_reload'
alias shell-reload='shell_reload'
