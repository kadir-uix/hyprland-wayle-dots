-- Hyprland (Lua config) lines that go with this setup. Load this file from
-- your config with dofile(), or copy the parts you want.

-- Tap Super to open or close Fuzzel.
hl.bind("SUPER + SUPER_L", hl.dsp.exec_cmd("pkill -x fuzzel || fuzzel"), { release = true })

-- Open and close layers (Fuzzel, panels) in 150 ms.
-- emphasizedDecel and emphasizedAccel are Caelestia's bezier curves: use your own names otherwise.
hl.animation({ leaf = "layersIn", enabled = true, speed = 1.5, bezier = "emphasizedDecel", style = "slide" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.5, bezier = "emphasizedDecel" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "emphasizedAccel", style = "slide" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.5, bezier = "emphasizedAccel" })

-- Window border colors written by the Wayle theme picker (absent until a theme is picked).
local wayle_colors = os.getenv("HOME") .. "/.config/wayle/hypr-colors.lua"
local wayle_colors_file = io.open(wayle_colors)
if wayle_colors_file then
    wayle_colors_file:close()
    dofile(wayle_colors)
end

-- Start the wallpaper (configured in ~/.config/hypr/hyprpaper.conf) and the Wayle bar.
hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("wayle shell")
end)

-- Blur behind the Wayle bar pills and dropdown panels. ignore_alpha skips the transparent gaps between them.
hl.layer_rule({ match = { namespace = "wayle-bar-.*" }, blur = true, blur_popups = true, ignore_alpha = 0.2 })
