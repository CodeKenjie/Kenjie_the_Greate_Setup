-- Key Binds

---------------------------
-- PROGRAMS TO EXECUTE
---------------------------
local terminal    = "ghostty"

local mainMod = "SUPER"

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + SPACE", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

---------------------------
-- Scrolling Layout Binds
---------------------------
hl.bind(mainMod .. " + comma", hl.dsp.layout("colresize +0.1"))
hl.bind(mainMod .. " + period", hl.dsp.layout("colresize -0.1"))

---------------------------
-- Screenshots
---------------------------
hl.bind("CTRL + SHIFT + S", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy]]))
hl.bind("CTRL + SHIFT + A", hl.dsp.exec_cmd([[grim -g "$(slurp)" ~/Pictures/Screenshots/screenshot-$(date +%Y%m%d-%H%M%S).png]]))

---------------------------
-- Workspace and windows
---------------------------
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

---------------------------
-- Mouse Quickshell Binds
---------------------------
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

---------------------------
-- Globals Quickshell Binds
---------------------------
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,             hl.dsp.global("quickshell:wsShow"))
end
hl.bind(mainMod .. " + Z", hl.dsp.global("quickshell:pinTopBar"))
hl.bind(mainMod .. " + U", hl.dsp.global("quickshell:fullSysMaintenance"))
hl.bind(mainMod .. " + I", hl.dsp.global("quickshell:sysInfo"))
hl.bind(mainMod .. " + M", hl.dsp.global("quickshell:openMixer"))
hl.bind(mainMod .. " + N", hl.dsp.global("quickshell:openNotifPanel"))
hl.bind(mainMod .. " + F", hl.dsp.global("quickshell:openLauncher"))
hl.bind(mainMod .. " + A", hl.dsp.global("quickshell:openWp"))
hl.bind(mainMod .. " + T", hl.dsp.global("quickshell:openThemes"))

---------------------------
-- Media Binds
---------------------------
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("~/scripts/volume-up.sh"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("~/scripts/volume-down.sh"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("~/scripts/mute.sh"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("~/scripts/mic-mute.sh"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 2%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 2%-"),                  { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

