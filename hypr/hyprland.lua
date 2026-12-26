-- NOCTURNE — Hyprland 0.57+ Lua theme layer
-- Merge this into your existing ~/.config/hypr/hyprland.lua.
-- This is a theme fragment, not a complete replacement config.

-- Fixed 1.0 scaling, tested on the 1920x1080 eDP-1 display.
hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = "rgba(718bb5ff)",
            inactive_border = "rgba(303d54ff)",
        },
        layout = "dwindle",
    },
    decoration = {
        rounding = 9,
        active_opacity = 1.0,
        inactive_opacity = 0.96,
        shadow = {
            enabled = true,
            range = 16,
            render_power = 3,
            color = "rgba(000000cc)",
        },
        blur = {
            enabled = true,
            size = 4,
            passes = 2,
            vibrancy = 0.08,
        },
    },
    animations = { enabled = true },
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})

-- Core keyboard shortcuts (Hyprland 0.57 Lua API).
-- Super+Enter: terminal | Super+D: application launcher
-- Super+Q: close focused window | Super+F: toggle fullscreen
hl.bind("SUPER + Return", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind("SUPER + Q", hl.dsp.exec_cmd("hyprctl dispatch killactive"))
hl.bind("SUPER + F", hl.dsp.exec_cmd("hyprctl dispatch fullscreen"))
