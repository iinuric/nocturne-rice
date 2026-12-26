# Nocturne

A dark, gothic Hyprland rice for Arch Linux.

Nocturne uses a restrained midnight palette, elegant typography, and a clean, minimal workflow.

## Design

- Near-black, midnight blue, and muted silver
- Hyprland 0.57+ Lua theme layer
- Waybar, Kitty, Dunst, and Hyprlock
- Optional wallpapers and helper scripts (not bundled)

## Repository layout

- `hypr/hyprland.lua` — Hyprland theme fragment for Lua-based releases
- `hypr/hyprlock.conf` — lock-screen styling
- `waybar/` — Waybar configuration and styling
- `kitty/` — Kitty terminal configuration
- `dunst/` — notification styling
- `wallpapers/` and `assets/` — optional user-supplied visual assets
- `scripts/` — optional helper scripts

## Current status

Waybar, Kitty, Dunst, Hyprland theme, and Hyprlock configurations are included. The installer backs up files before replacing them and does not install packages or modify your Hyprland configuration.

## Install

Review the script, then run:

```bash
chmod +x install.sh
./install.sh
```

It copies only the included Waybar, Kitty, and Dunst configurations. For Hyprland, merge `hypr/hyprland.lua` into your existing `~/.config/hypr/hyprland.lua`; do not replace your full config with this theme fragment. Copy `hypr/hyprlock.conf` to `~/.config/hypr/hyprlock.conf` if you use Hyprlock.

## Requirements

Arch Linux and the relevant applications: Hyprland 0.57+, Waybar, Kitty, Dunst, and Hyprlock. Inter and a Nerd Font are recommended. Optional click actions may need applications such as `pavucontrol`.

## License

MIT. See [LICENSE](LICENSE).
