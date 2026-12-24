-- Hyprland reports errors inside a module; a missing local module is optional.
pcall(require, "./autostart_local")
