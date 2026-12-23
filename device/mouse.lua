local dev = require("device.list")

-- mouse config
hl.device(
    {
        name = dev.mouse.name,
        sensitivity = -0.4,
        enabled = true,
        accel_profile = flat,
        scroll_factor = 0.5,
        natural_scroll = false,
        left_handed = false, -- swap left and right mouse buttons
    }
)

-- touchpad config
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
