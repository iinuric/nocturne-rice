# Nocturne

A dark, gothic Hyprland rice for Arch Linux.

Nocturne uses a restrained midnight palette, elegant typography, and a clean, minimal workflow.

## Design

- Near-black, midnight blue, and muted silver
- Hyprland 0.57+ Lua theme layer
- Waybar with an original animated star emblem
- Kitty, Dunst, and Hyprlock
- Optional wallpapers and helper scripts (not bundled)

## Repository layout

- `hypr/hyprland.lua` — Hyprland theme fragment for Lua-based releases
- `hypr/hyprlock.conf` — lock-screen styling
- `waybar/` — Waybar configuration, styling, and animated emblem script
- `kitty/` — Kitty terminal configuration
- `dunst/` — notification styling
- `wallpapers/` and `assets/` — optional user-supplied visual assets

## Current status

Waybar, its CPU-aware animated star, Kitty, Dunst, Hyprland theme, and Hyprlock configurations are included. The installer backs up files before replacing them and does not install packages or modify your Hyprland configuration.

## Install

Review the script, then run:

```bash
chmod +x install.sh
./install.sh
```

It copies the complete Waybar folder (including the animation script), Kitty, and Dunst configurations. For Hyprland, merge `hypr/hyprland.lua` into your existing `~/.config/hypr/hyprland.lua`; do not replace your full config with this theme fragment. Copy `hypr/hyprlock.conf` to `~/.config/hypr/hyprlock.conf` if you use Hyprlock.

## Animated Waybar emblem

The `custom/sigil` module runs `waybar/scripts/nocturne-star.sh`. It cycles through original star and sparkle glyphs, slowing down while the system is idle and gently speeding up during higher CPU activity. It uses Bash and standard Linux process statistics; no custom font is required.

## Requirements

Arch Linux and the relevant applications: Hyprland 0.57+, Waybar, Bash, Kitty, Dunst, and Hyprlock. Inter and a Nerd Font are recommended. Optional click actions may need applications such as `pavucontrol`.

## License

MIT. See [LICENSE](LICENSE).
