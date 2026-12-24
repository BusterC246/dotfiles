# Dotfiles

Personal configuration files managed with [GNU Stow](https://www.gnu.org/software/stow/). Any top-level directory whose contents are dot-entries (`.config`, `.local`, `.zshenv`) is a stow package and gets linked into `$HOME`. Directories that only hold repo tooling, such as `.github` and `scripts`, are never linked.

[CI workflow](.github/workflows/ci.yml)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](LICENSE)

## What's in here

- Shell — `env.sh` and `interactive.sh` sourced by `.zshrc` and `.bashrc`
- Zsh — `.zshrc`, `.zprofile`, `.zshenv` under `$XDG_CONFIG_HOME/zsh`
- Hyprland — Lua config plus `autostart.lua`, `input.lua`, `monitors.lua`, `window_rules.lua`
- Hypridle / Hyprlock — idle and lockscreen config
- Kitty, Ghostty, Wezterm, Foot, Alacritty — terminal configs
- Neovim — `init.lua` with Mason, LSP, and Treesitter
- GTK, Qt5ct, Kvantum, Mako, Tofi — theming and notifications
- Opencode — agent config (runtime state like `service.json` is gitignored)

## Installation

Clone the repo using its GitHub **Code** URL. Review the simulation before installing:

```sh
git clone '<repository-url>' ~/.dotfiles
cd ~/.dotfiles
./sync.sh --simulate
./sync.sh
```

This stows every package. Directories without dot-entries, such as `.github` and `scripts`, are skipped, and `sync.sh` refuses to run if a package would link a non-dot path into `$HOME`. The only deliberate exception is `hyprland/hypr.sh`, which is linked to `~/hypr.sh`; add any further exceptions to `STOW_ALLOWED_ROOT_ENTRIES` in `scripts/stow-lib.sh`. To stow only specific packages:

```sh
STOW_PACKAGES="zsh shell" ./sync.sh
```

To skip packages:

```sh
STOW_SKIP="hyprland gtk" ./sync.sh
```

To see what would happen without changing anything:

```sh
./sync.sh --simulate
```

`./sync.sh check` reports conflicts with a nonzero status. Neither command
changes Git settings. To use the optional ShellCheck hook, first inspect
`.githooks/pre-commit` and your existing `git config --get core.hooksPath`.
If you do not already manage hooks, opt in with
`git config --local core.hooksPath .githooks`. Hooks do not sanitize commits.

To remove everything:

```sh
./uninstall.sh
```

## Shared Bash and Zsh environment

On a fresh installation, run `./scripts/setup-shell.sh` once before
`./sync.sh shell bash zsh` to prepare application directories. The setup
script is optional; simply loading the environment creates no directories.
Bash prefers an existing `~/.bash_profile` over `~/.bash_login`, so check
that it delegates to the tracked startup files if you keep one.

`~/.config/shell/env.sh` sources POSIX shell fragments in this order:
`00-xdg`, `10-path`, `20-applications`, `30-development`, `40-desktop`.
Put machine-specific exports in `env.d/90-local.sh` next to those files.
It loads last and is ignored by Git. Keep prompts, completion and keybindings
in the shell-specific files. Shared aliases and functions live in `aliases.sh`
and `functions.sh`; `interactive.sh` handles keychain startup.

When migrating, move any required GPU overrides (`LIBVA_DRIVER_NAME`,
`RUSTICL_ENABLE`, `VDPAU_DRIVER`) to `90-local.sh`; fresh clones no longer
assume AMD hardware. Local and OpenCode binaries are added before system
directories if absent. Installer-generated `~/.local/bin/env` is no longer
sourced. npm uses its default temporary directory instead of `NPM_CONFIG_TMP`.

Run `shell_reload` to reread settings, aliases and functions without restarting
keychain. Existing overrides remain in effect; unset old values first if
changing a default. A new desktop login refreshes apps outside the shell.
Run `./scripts/test-shell.sh` to check sh, Bash and Zsh in isolation.

## Dependencies

Most of these are cosmetic — the dotfiles work without them, they just won't look the same. Install them if you want the Gruvbox/Dvorak look:

- [JetBrains Mono](https://github.com/JetBrains/JetBrainsMono) font
- [Bibata](https://github.com/ful1e5/Bibata_Cursor) cursor theme
- [Ayu](https://github.com/dempfi/ayu) color scheme

Install Bibata under `${XDG_DATA_HOME:-$HOME/.local/share}/icons/`. The shell
package adds this directory to Xcursor's default search path for X11 and
XWayland apps without creating `~/.icons`. An existing `XCURSOR_PATH` takes
precedence. Log out and back in to refresh the desktop environment.

Here's what each theme-related package controls:

| Package | Controls | Theme used |
|---------|----------|------------|
| `gtk/` | GTK 4 settings | Gruvbox-Orange-Dark |
| `ghostty/` | Ghostty terminal | Ayu-Dark |
| `kvantum/` | Qt5 apps (Kvantum theme engine) | AyuDark |
| `kitty/` | Kitty terminal font | JetBrains Mono |
| `wezterm/` | Wezterm terminal color scheme | Gruvbox Dark |
| `shell/.config/shell/env.d/40-desktop.sh` | GTK theme, cursor theme, XKB layout | overridable via `90-local.sh` |

Most values can be overridden with environment variables instead of editing files:

```sh
export TERMINAL=kitty
export BROWSER=librewolf
export GTK_THEME=Gruvbox-Orange-Dark
export XKBVARIANT=dvorak
export WEZTERM_COLOR_SCHEME='Gruvbox Dark'
export SPELLLANG=en
```

## Making it your own

The [Hyprland configuration](https://wiki.hypr.land/configuring/core) uses
preferred monitor modes and no hardware-specific startup commands by default.
These optional files beside `hyprland.lua` are ignored by Git:

- `monitors_local.lua` replaces the default layout. Define the entire layout here.
- `autostart_local.lua` can register startup commands with `hl.on("hyprland.start", ...)`.

If Stow linked individual files, run `./sync.sh hyprland` after creating
these modules. Do not edit the shared files to hold private settings.
See [OpenCode setup](opencode/.config/opencode/README.md) for its local paths.

## Before publishing

Review `git status --short --ignored`, the staged diff, and the commit author
email. Choose your [GitHub noreply address](https://docs.github.com/en/account-and-profile/how-tos/email-preferences/setting-your-commit-email-address)
if you want email privacy. Never upload a raw working directory: ignored files
can include credentials and shell history. Deleting files in a later commit
does not remove them from history. For a new public repository, export only
reviewed files without `.git` and start a new history.

## License

Repository-owned material is [GPL-3.0](LICENSE). Bundled third-party files
retain their own licenses; see [third-party notices](THIRD_PARTY_NOTICES.md).
