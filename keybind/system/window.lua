local ky  = require("keybind.keys")
local dev = require("device.list")

-- close window
hl.bind(ky.modifier.alt .. " + W", hl.dsp.window.close())
-- local closeWindowBind =
-- closeWindowBind:set_enabled(false)

-- mouse
-- Drag windows: mouse
hl.bind(ky.modifier.alt .. "+" .. dev.mouse.left_b,    hl.dsp.window.drag(),   { mouse = true })
-- Resize window: mouse
hl.bind(ky.modifier.alt .. "+" .. dev.mouse.right_b,   hl.dsp.window.resize(), { mouse = true })
