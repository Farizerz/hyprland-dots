hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

hl.window_rule({
    name = "reduce-opacity-common-apps",
    match = { class = "^(code|thunar|discord|steam|mousepad)$" },
    opacity = "0.90 0.90",
})

hl.window_rule({
    name = "reduce-opacity-web-apps",
    match = { class = ".*chrome-(chatgpt|netflix|canary\\.discord|open\\.spotify|web\\.whatsapp|web\\.telegram).*" },
    opacity = "0.90 0.90",
})

hl.window_rule({
    name = "hide-hidden-title-windows",
    match = { title = "^(hidden)$" },
    opacity = "0 0",
    no_blur = true,
})

hl.window_rule({
    name = "float-file-dialogs",
    match = {
        title = ".*(Open File|Open Folder|Open|Save|Save As|Export|Import|Choose File|Rename|Copy|Move|Replace|File Operation Progress).*",
        class = ".*",
    },
    float = true,
    size = { 800, 600 },
})

hl.window_rule({
    name = "float-utility-windows",
    match = { class = "^(org\\.gnome\\.Calculator|org\\.gnome\\.eog|org\\.pulseaudio\\.pavucontrol|Screensaver)$" },
    float = true,
})

hl.window_rule({
    name = "size-utility-windows",
    match = { class = "^(org\\.gnome\\.Calculator|org\\.gnome\\.eog|org\\.pulseaudio\\.pavucontrol)$" },
    size = { 800, 600 },
})

hl.window_rule({
    name = "focus-file-dialogs-on-request",
    match = {
        title = ".*(Open File|Open Folder|Open|Save|Save As|Export|Import|Choose File|Rename|Copy|Move|Replace).*",
        class = ".*",
    },
    focus_on_activate = true,
})

hl.window_rule({
    name = "focus-pavucontrol-on-request",
    match = { class = "^(org\\.pulseaudio\\.pavucontrol)$" },
    focus_on_activate = true,
})

hl.window_rule({
    name = "tile-scrcpy",
    match = { class = "^(scrcpy)$" },
    tile = true,
})

hl.window_rule({
    name = "fullscreen-screensaver",
    match = { class = "^(Screensaver)$" },
    fullscreen = true,
})

hl.window_rule({
    name = "move-bluetoothctl-to-hidden-workspace",
    match = { title = "^(bluetoothctl)$" },
    workspace = "special:hidden silent",
})

hl.window_rule({
    name = "hide-xwayland-video-bridge",
    match = { class = "^(xwaylandvideobridge)$" },
    opacity = "0.0 override",
    no_anim = true,
    no_initial_focus = true,
    max_size = { 1, 1 },
    no_blur = true,
    no_focus = true,
})
