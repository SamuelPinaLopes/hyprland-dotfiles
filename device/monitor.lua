local dev   = require("device.list")

-- general, monitors without specification
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "1.0",
})

-- laptop lid
hl.monitor(
    {
        output      = dev.screen,
        mode        = "1920x1080@60",
        position    = "0x0",
        scale       = "1.0",
        --cm          = "wide",
        --sdrbrightness = 1,
        --sdrsaturation = 1.3,
        bitdepth    = 10,
    }
)

-- monitor hdmi/tv
hl.monitor(
    {
        output      = dev.hdmi,
        mode        = "1920x1080@60",
        position    = "auto-up",
        scale       = "1.2",
        cm          = "hdr",
        sdrbrightness = 0.5,
        sdrsaturation = 0.7,
        bitdepth    = 8,
    }
)
