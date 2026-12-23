local dev = require("device.list")

hl.device(
    {
        name = dev.touchpad.name,
        sensitivity = 0.2,
        natural_scroll = false,
        scroll_factor = 0.30,
        accel_profile = flat,
        disable_while_typing = true,
        --middle_button_emulation = false -- Emulate middle-click with left + right buttons
    }
)

hl.gesture(
    {
        fingers = 3,
        direction = "horizontal",
        action = "workspace"
    }
)
