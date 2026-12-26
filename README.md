# Nocturne

A dark, gothic Hyprland rice for Arch Linux.

Nocturne is a personal desktop configuration project built around a restrained midnight palette, elegant typography, and a clean, minimal workflow.

## Design direction

- **Palette:** near-black, midnight blue, and muted silver
- **Desktop:** Hyprland (Lua configuration)
- **Bar:** Waybar
- **Terminal:** Kitty
- **Notifications:** Dunst
- **Lock screen:** Hyprlock
- **Idle management:** Hypridle

The goal is a cohesive desktop without unnecessary packages or background services.

## Repository layout

```text
nocturne-rice/
├── hypr/          # Hyprland, Hyprlock, and Hypridle configuration
├── waybar/        # Waybar configuration and styling
├── kitty/         # Kitty terminal configuration
├── dunst/         # Notification styling
├── wallpapers/    # Desktop wallpapers
├── assets/        # Fonts, icons, and visual assets
├── scripts/       # Small helper scripts
├── install.sh     # Safe installer (backs up existing files)
├── LICENSE
└── README.md
```

## Status

Early development. Configurations will be added and tested incrementally on Arch Linux.

## Installation

The installer will be documented here once the initial configuration has been tested. Do not run an installer from an unreviewed branch.

## Notes

- Existing user configuration should be backed up before changes.
- Optional components should remain optional.
- No package should be installed unless it is needed by the selected setup.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE).
