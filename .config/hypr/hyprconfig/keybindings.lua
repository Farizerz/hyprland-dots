local terminal = "alacritty"
local fileManager = "thunar"
local menu = "rofi -show drun"
local browser = "chromium"

local alt = "ALT"
local super = "SUPER"

hl.bind(alt .. " + grave", hl.dsp.focus({ workspace = 1 }))

for i = 1, 10 do
    local key = i % 10
    local workspace = i + 1
    hl.bind(alt .. " + " .. key, hl.dsp.focus({ workspace = workspace }))
    hl.bind(alt .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = workspace }))
end

hl.bind(alt .. " + SHIFT + grave", hl.dsp.window.move({ workspace = 1 }))
hl.bind(alt .. " + TAB", hl.dsp.window.cycle_next())

hl.bind(alt .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(alt .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(alt .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(alt .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(alt .. " + SHIFT + left", hl.dsp.window.swap({ direction = "left" }))
hl.bind(alt .. " + SHIFT + right", hl.dsp.window.swap({ direction = "right" }))
hl.bind(alt .. " + SHIFT + up", hl.dsp.window.swap({ direction = "up" }))
hl.bind(alt .. " + SHIFT + down", hl.dsp.window.swap({ direction = "down" }))

hl.bind(alt .. " + F4", hl.dsp.window.close())
hl.bind(alt .. " + V", hl.dsp.window.float())
hl.bind(alt .. " + SHIFT + P", hl.dsp.window.pseudo())
hl.bind(alt .. " + J", hl.dsp.layout("togglesplit"))

hl.bind(alt .. " + U", hl.dsp.window.resize({ x = -30, y = 0, relative = true }))
hl.bind(alt .. " + P", hl.dsp.window.resize({ x = 30, y = 0, relative = true }))
hl.bind(alt .. " + I", hl.dsp.window.resize({ x = 0, y = -30, relative = true }))
hl.bind(alt .. " + O", hl.dsp.window.resize({ x = 0, y = 30, relative = true }))

hl.bind(alt .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(alt .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(alt .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(alt .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(alt .. " + F", hl.dsp.window.fullscreen())
hl.bind("F11", hl.dsp.window.fullscreen())

hl.bind(super .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(super .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(super .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(super .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(super .. " + V", hl.dsp.window.float())
hl.bind(super .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(super .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(super .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(super .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(super .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

for i = 4, 10 do
    local key = i % 10
    hl.bind(super .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(super .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(super .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(super .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(super .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(super .. " + ESCAPE", hl.dsp.exec_cmd("wlogout --buttons-per-row 6"))
hl.bind(super .. " + P", hl.dsp.exec_cmd("$HOME/.config/scripts/rofi-battery.sh"))
hl.bind(super .. " + W", hl.dsp.exec_cmd("$HOME/.config/scripts/rofi-wifi.sh"))
hl.bind(super .. " + B", hl.dsp.exec_cmd("$HOME/.config/scripts/rofi-bluetooth.sh"))
hl.bind(super .. " + PERIOD", hl.dsp.exec_cmd([[rofi -show emoji -emoji-mode copy -theme-str 'prompt { enabled: false; }' -emoji-format '{emoji}' -theme "~/.config/rofi/themes/emoji.rasi"]]))
hl.bind(super .. " + TAB", hl.dsp.exec_cmd("$HOME/.config/scripts/rofi-wallpaper.sh"))
hl.bind(super .. " + SHIFT + TAB", hl.dsp.exec_cmd("$HOME/.config/scripts/change-wallpaper.sh"))
hl.bind(super .. " + T", hl.dsp.exec_cmd("$HOME/.config/scripts/rofi-visual.sh"))
hl.bind(super .. " + M", hl.dsp.exec_cmd("$HOME/.config/scripts/toggle-mic.sh"))
hl.bind(super .. " + PRINT", hl.dsp.exec_cmd([[grim - | wl-copy && notify-send "Screenshot copied to clipboard"]]))
hl.bind(super .. " + SHIFT + S", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | swappy -f -]]))
hl.bind(super .. " + C", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind(super .. " + X", hl.dsp.exec_cmd("waybar &"))
hl.bind(super .. " + SHIFT + X", hl.dsp.exec_cmd("pkill waybar && waybar &"))
hl.bind(super .. " + D", hl.dsp.exec_cmd("$HOME/.config/scripts/toggle-monitor.sh"))

hl.bind(super .. " + 1", hl.dsp.exec_cmd(browser .. [[ --profile-directory="Profile 1"]]))
hl.bind(super .. " + 2", hl.dsp.exec_cmd("code"))
hl.bind(super .. " + 3", hl.dsp.exec_cmd(browser .. [[ --profile-directory="Profile 2"]]))

hl.bind(alt .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(alt .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("$HOME/.config/scripts/switch-monitor.sh"), { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("$HOME/.config/scripts/switch-monitor.sh"), { locked = true })
