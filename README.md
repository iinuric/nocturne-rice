# Nocturne

A dark, gothic Hyprland rice for Arch Linux.

Nocturne uses a restrained midnight palette, elegant typography, and a clean, minimal workflow.

## Design

- Near-black, midnight blue, and muted silver
- Hyprland (Lua configuration)
- Waybar, Kitty, and Dunst
- Planned: Hyprlock, Hypridle, wallpapers, and helper scripts

## Repository layout

- `hypr/` — Hyprland, Hyprlock, and Hypridle
- `waybar/` — Waybar configuration and styling
- `kitty/` — Kitty terminal configuration
- `dunst/` — notification styling
- `wallpapers/` and `assets/` — visual assets
- `scripts/` — helper scripts

## Current status

Initial Waybar, Kitty, and Dunst styling is included. The installer backs up files before replacing them and does not install packages. Hyprland is intentionally left untouched until the current Lua configuration is reviewed.

## Install

Review the script, then run:

```bash
chmod +x install.sh
./install.sh
```

It copies only the included Waybar, Kitty, and Dunst configurations. It does not change Hyprland.

## Requirements

Arch Linux and the relevant applications. Inter and a Nerd Font are recommended for the intended typography and icons.

## License

MIT. See [LICENSE](LICENSE).
