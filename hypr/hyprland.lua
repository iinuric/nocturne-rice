-- NOCTURNE — Hyprland 0.57.0 Lua theme layer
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

-- Core keyboard shortcuts (Hyprland 0.57.0 Lua API).
-- Super+Enter: terminal | Super+D: application launcher
-- Super+Q: close focused window | Super+F: toggle fullscreen
hl.bind("SUPER + Return", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind("SUPER + Q", hl.dsp.exec_cmd("hyprctl dispatch killactive"))
hl.bind("SUPER + F", hl.dsp.exec_cmd("hyprctl dispatch fullscreen"))

-- ZEIBYTES-INSPIRED FULL KEYBIND SET
-- Adapted for this rice: Kitty, Wofi, Dolphin, and Brave.
-- Existing working Super+Enter / Super+D / Super+Q / Super+F are kept.

-- Apps
hl.bind("SUPER + E", hl.dsp.exec_cmd("dolphin"))
hl.bind("SUPER + O", hl.dsp.exec_cmd("dolphin"))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("flatpak run com.brave.Browser"))

-- Window actions and layout
hl.bind("SUPER + C", hl.dsp.exec_cmd("hyprctl dispatch killactive"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("hyprctl dispatch exit"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("hyprctl dispatch togglefloating"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("hyprctl dispatch pseudo"))
hl.bind("SUPER + J", hl.dsp.exec_cmd("hyprctl dispatch togglesplit"))

-- Focus movement
hl.bind("SUPER + LEFT", hl.dsp.exec_cmd("hyprctl dispatch movefocus l"))
hl.bind("SUPER + RIGHT", hl.dsp.exec_cmd("hyprctl dispatch movefocus r"))
hl.bind("SUPER + UP", hl.dsp.exec_cmd("hyprctl dispatch movefocus u"))
hl.bind("SUPER + DOWN", hl.dsp.exec_cmd("hyprctl dispatch movefocus d"))

-- Workspaces 1-10
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace and workspace scrolling
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Mouse window movement / resizing
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop audio and brightness keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"))

-- Media controls
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))

-- Extra 0.57.0 Lua-native shortcuts
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })
hl.bind("SUPER + TAB", hl.dsp.window.cycle_next(), { description = "Focus next window" })

-- Zei source config also mapped Super+quote to the browser.
hl.bind("SUPER + quotedbl", hl.dsp.exec_cmd("flatpak run com.brave.Browser"))
