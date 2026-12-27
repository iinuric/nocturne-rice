# Nocturne

## Hyprland compatibility

This rice targets **Hyprland 0.57.2** and uses its Lua configuration API. Use `hypr/hyprland.lua` as the Hyprland configuration source; the legacy `hyprland.conf` format is not used by Hyprland 0.57.2.

A dark, gothic Hyprland rice for Arch Linux.

Nocturne uses a restrained midnight palette, elegant typography, and a clean, minimal workflow.

## Design

- Near-black, midnight blue, and muted silver
- Hyprland 0.57+ Lua theme layer
- Waybar with an original animated star emblem
- Kitty, Dunst, and Hyprlock
- Cava audio visualizer configuration
- GTK 3/4 dark preferences
- Fish shell colors
- Fuzzel Wayland launcher theme

## Repository layout

- `hypr/hyprland.lua` — Hyprland 0.57.2 theme fragment and module loader
- `hypr/keybindings.lua` — separate, active Hyprland 0.57.2 keybindings
- `hypr/hyprlock.conf` — lock-screen styling
- `waybar/` — Waybar configuration, styling, and animated emblem script
- `kitty/` — Kitty terminal configuration
- `dunst/` — notification styling
- `cava/config` — midnight-blue Cava terminal visualizer
- `gtk-3.0/settings.ini`, `gtk-4.0/settings.ini` — dark GTK preferences
- `fish/config.fish` — Nocturne Fish colors and user-local PATH
- `fuzzel/fuzzel.ini` — midnight-blue application launcher
- `wallpapers/` and `assets/` — optional visual assets

## Current status

Waybar, its CPU-aware animated star, Kitty, Dunst, Hyprland theme, Hyprlock, Cava, GTK preferences, Fish colors, and Fuzzel configuration are included. The installer backs up files before replacing them and does not install packages or modify your Hyprland configuration.

## Keybindings

| Shortcut | Action |
|---|---|
| Super + Enter | Kitty terminal |
| Super + D | Fuzzel application launcher |
| Super + E | Dolphin file manager |
| Super + B | Brave browser (Flatpak) |
| Super + Q | Close focused window |
| Super + F | Toggle fullscreen |
| Super + V | Toggle floating |
| Super + P | Toggle pseudo-tile |
| Super + J | Toggle split |
| Super + Arrow keys | Move focus |
| Super + 1–0 | Switch workspaces 1–10 |
| Super + Shift + 1–0 | Move window to workspaces 1–10 |
| Super + S / Shift + S | Toggle / move window to special workspace |
| Super + L | Lock screen |
| Super + M | Exit Hyprland |

Laptop volume, microphone mute, brightness, media, and mouse-drag/resize bindings are also included. Optional actions require their corresponding utilities.

## Install

Review the script, then run:

```bash
chmod +x install.sh
./install.sh
```

The installer copies the components it currently supports. Install the additional packages with:

```bash
sudo pacman -S cava gtk3 gtk4 fish fuzzel
```

Copy the additional configurations:

```bash
mkdir -p ~/.config/{cava,gtk-3.0,gtk-4.0,fish,fuzzel}
cp cava/config ~/.config/cava/config
cp gtk-3.0/settings.ini ~/.config/gtk-3.0/settings.ini
cp gtk-4.0/settings.ini ~/.config/gtk-4.0/settings.ini
cp fish/config.fish ~/.config/fish/config.fish
cp fuzzel/fuzzel.ini ~/.config/fuzzel/fuzzel.ini
```

The Fish file is a complete theme-oriented config, so merge it with any personal functions or settings you already have rather than blindly overwriting them. Cava's supplied configuration uses PulseAudio-compatible input and the ncurses terminal output.

For Hyprland, copy `hypr/keybindings.lua` to `~/.config/hypr/keybindings.lua` and merge the theme settings from `hypr/hyprland.lua` into your existing `~/.config/hypr/hyprland.lua`. The Lua file ends with `require("keybindings")`, which loads the separate keybinding module. Remove or disable older duplicate binds in your main config. Do not replace your full config with this theme fragment. Copy `hypr/hyprlock.conf` to `~/.config/hypr/hyprlock.conf` if you use Hyprlock.

## Animated Waybar emblem

The `custom/sigil` module runs `waybar/scripts/nocturne-star.sh`. It cycles through original star and sparkle glyphs, slowing down while the system is idle and gently speeding up during higher CPU activity. It uses Bash and standard Linux process statistics; no custom font is required.

## Requirements

Arch Linux and the relevant applications: Hyprland 0.57+, Waybar, Bash, Kitty, Dunst, Hyprlock, Cava, GTK 3/4, Fish, and Fuzzel. Inter and a Nerd Font are recommended. Optional click actions may need applications such as `pavucontrol`.

GTK settings apply to GTK applications that respect these settings; libadwaita applications may require their own supported appearance controls.

## License

MIT. See [LICENSE](LICENSE).
