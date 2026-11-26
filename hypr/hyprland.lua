-- Hyprland 0.57+ configuration, migrated from hyprland.conf.
-- The legacy .conf files are retained as a reference.

hl.monitor({ output = "DP-2", mode = "2560x1440@180", position = "auto", scale = 1 })
hl.monitor({ output = "DP-1", mode = "preferred", position = "auto", scale = 1 })
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1 })

hl.config({
    ["xwayland.force_zero_scaling"] = true,
})

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

hl.config({
    ["general.gaps_in"] = 5,
    ["general.gaps_out"] = 10,
    ["general.border_size"] = 1,
    ["general.col.active_border"] = "rgba(ffffff99)",
    ["general.col.inactive_border"] = "rgba(ffffff33)",
    ["general.resize_on_border"] = false,
    ["general.allow_tearing"] = false,
    ["general.layout"] = "dwindle",
    ["decoration.rounding"] = 10,
    ["decoration.rounding_power"] = 2,
    ["decoration.active_opacity"] = 1.0,
    ["decoration.inactive_opacity"] = 0.85,
    ["decoration.shadow.enabled"] = true,
    ["decoration.shadow.range"] = 4,
    ["decoration.shadow.render_power"] = 3,
    ["decoration.shadow.color"] = "rgba(1a1a1aee)",
    ["decoration.blur.enabled"] = true,
    ["decoration.blur.size"] = 1,
    ["decoration.blur.passes"] = 6,
    ["decoration.blur.vibrancy"] = 0.1696,
    ["animations.enabled"] = true,
})

hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear", { type = "bezier", points = { {0, 0}, {1, 1} } })
hl.curve("almostLinear", { type = "bezier", points = { {0.5, 0.5}, {0.75, 1} } })
hl.curve("quick", { type = "bezier", points = { {0.15, 0}, {0.1, 1} } })
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.1, bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })
hl.window_rule({ name = "rule-1", match = { float = false, workspace = "w[tv1]" }, border_size = 1 })
hl.window_rule({ name = "rule-2", match = { float = false, workspace = "f[1]" }, border_size = 1 })

hl.config({
    ["dwindle.preserve_split"] = true,
    ["master.new_status"] = "master",
    ["misc.force_default_wallpaper"] = 0,
    ["misc.disable_hyprland_logo"] = true,
    ["misc.disable_splash_rendering"] = true,
    ["input.kb_layout"] = "us",
    ["input.kb_variant"] = "de_se_fi",
    ["input.kb_model"] = "",
    ["input.kb_options"] = "ctrl:nocaps",
    ["input.kb_rules"] = "",
    ["input.repeat_rate"] = 50,
    ["input.repeat_delay"] = 220,
    ["input.follow_mouse"] = 1,
    ["input.sensitivity"] = 0,
    ["input.touchpad.natural_scroll"] = false,
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.device({ name = "epic-mouse-v1", sensitivity = -0.5 })
-- Keybindings
hl.bind("SUPER + T", hl.dsp.exec_cmd("alacritty"))
hl.bind("SUPER + W", hl.dsp.window.close())
hl.bind("SUPER + B", hl.dsp.exec_cmd("brave"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("nautilus"))
hl.bind("SUPER + V", function()
    hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
    hl.dispatch(hl.dsp.window.resize({ x = 1280, y = 800 }))
    hl.dispatch(hl.dsp.window.center())
end)
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("walker"))
hl.bind("SUPER + SHIFT + RETURN", hl.dsp.exec_cmd("1password"))
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("~/.dotfiles/bin/toggle-theme.sh"))
hl.bind("SUPER + P", hl.dsp.window.pseudo())
hl.bind("SUPER + O", hl.dsp.layout("togglesplit"))
hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind("SUPER + 1", hl.dsp.focus({ workspace = "1" }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = "2" }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = "3" }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = "4" }))
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = "5" }))
hl.bind("SUPER + 6", hl.dsp.focus({ workspace = "6" }))
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = "7" }))
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = "8" }))
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = "9" }))
hl.bind("SUPER + 0", hl.dsp.focus({ workspace = "10" }))
hl.bind("SUPER + CTRL + H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + K", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + J", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = "1", follow = true }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = "2", follow = true }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = "3", follow = true }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = "4", follow = true }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = "5", follow = true }))
hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = "6", follow = true }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = "7", follow = true }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = "8", follow = true }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = "9", follow = true }))
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = "10", follow = true }))
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic", follow = true }))
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("SUPER + ESCAPE", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("hyprpicker"))
hl.bind("SUPER + SHIFT + P", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind("SUPER + SHIFT + CTRL + P", hl.dsp.exec_cmd("hyprshot -m window --clipboard-only"))
hl.bind("SUPER + SHIFT + CTRL + ALT + P", hl.dsp.exec_cmd("hyprshot -m output --clipboard-only"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume raise"), { description = "Volume up", repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume lower"), { description = "Volume down", repeating = true, locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { description = "Mute", repeating = true, locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"), { description = "Mute microphone", repeating = true, locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness raise"), { description = "Brightness up", repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness lower"), { description = "Brightness down", repeating = true, locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
-- Window rules
hl.window_rule({ name = "rule-3", match = { class = ".*" }, suppress_event = "maximize" })
hl.window_rule({ name = "rule-4", match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false }, no_initial_focus = true })
hl.window_rule({ name = "rule-5", match = { class = "popup-term" }, float = true, size = "1400 900", center = true })
hl.window_rule({ name = "rule-6", match = { class = "^brave-calendar\\.google\\.com.*" }, float = true, size = "1600 1000", center = true })
hl.window_rule({ name = "rule-7", match = { class = "^1Password$" }, float = true, size = "1200 800", center = true })
hl.window_rule({ name = "rule-8", match = { class = "^org\\.gnome\\.Nautilus$" }, float = true, size = "1200 800", center = true })
hl.window_rule({ name = "rule-9", match = { class = "^org\\.gnome\\.NautilusPreviewer$" }, float = true, size = "1100 600", center = true })
hl.window_rule({ name = "rule-10", match = { class = "^xdg-desktop-portal-gtk$" }, float = true, size = "1100 700", center = true })
hl.window_rule({ name = "rule-11", match = { class = "^Todoist$" }, float = true, size = "1000 800", center = true })
hl.window_rule({ name = "rule-12", match = { class = "^Screensaver$" }, float = true, fullscreen = true, animation = "popin", border_size = 0 })

-- Lid-switch monitor reconfiguration remains disabled: it previously caused crashes.

-- Start services only when the compositor starts, not on config reload.
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("tmux setenv -g HYPRLAND_INSTANCE_SIGNATURE \"$HYPRLAND_INSTANCE_SIGNATURE\"")
    hl.exec_cmd("waybar")
    hl.exec_cmd("elephant")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("swayosd-server")
    hl.exec_cmd("swaync")
    hl.exec_cmd("hypridle")
end)

-- Overrides migrated from HyprMod. Edit the Lua file for future changes.
require("hyprland-gui")
