local dev = require("device.list")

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
