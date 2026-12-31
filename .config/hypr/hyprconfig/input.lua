hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0.5,
        touchpad = {
            natural_scroll = true,
            drag_lock = 0,
        },
    },
    cursor = {
        inactive_timeout = 30,
    },
})

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})
