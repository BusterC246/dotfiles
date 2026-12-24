#!/bin/sh
export GTK_THEME="${GTK_THEME:-Gruvbox-Orange-Dark}"
export HYPRCURSOR_SIZE="${HYPRCURSOR_SIZE:-24}"
export MOZ_DBUS_REMOTE=1
export PROTON_NO_WM_DECORATION=1
export QT_QPA_PLATFORMTHEME="qt5ct"
export QT_STYLE_OVERRIDE="kvantum"
export WINE_NO_WM_DECORATION=1
export XCURSOR_SIZE="${XCURSOR_SIZE:-24}"
export XCURSOR_THEME="${XCURSOR_THEME:-Bibata-Modern-Classic}"
# Gentoo's libXcursor omits XDG icons. XCURSOR_PATH replaces its search list,
# so keep the legacy and system fallbacks after the user theme directory.
if [ -z "${XCURSOR_PATH:-}" ]; then
  export XCURSOR_PATH="$XDG_DATA_HOME/icons:$HOME/.cursors:$HOME/.icons:\
/usr/local/share/cursors/xorg-x11:/usr/local/share/cursors:/usr/local/share/icons:/usr/local/share/pixmaps:\
/usr/share/cursors/xorg-x11:/usr/share/cursors:/usr/share/pixmaps/xorg-x11:/usr/share/icons:/usr/share/pixmaps"
fi
export XKBLAYOUT="${XKBLAYOUT:-us}"
export XKBVARIANT="${XKBVARIANT:-dvorak}"
export XKB_DEFAULT_LAYOUT="${XKB_DEFAULT_LAYOUT:-us}"
export XKB_DEFAULT_VARIANT="${XKB_DEFAULT_VARIANT:-dvorak}"

export GRIM_DEFAULT_DIR="$XDG_PICTURES_DIR/screenshots"
export GTK2_RC_FILES="$XDG_CONFIG_HOME/gtk-2.0/gtkrc"
export GTK_RC_FILES="$XDG_CONFIG_HOME/gtk-1.0/gtkrc"
export HYPRCURSOR_THEME="HyprBibataModernClassicSVG"
