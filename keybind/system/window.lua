local ky  = require("keybind.keys")
local dev = require("device.list")
require("keybind.submap.main")
-- syntax: hl.bind("key to press", hl.dsp.submap("name of your submap"))

-- close window
hl.bind(ky.key.alt .. " + W", hl.dsp.window.close())
-- local closeWindowBind =
-- closeWindowBind:set_enabled(false)

-- window submap
hl.bind(ky.key.alt .. "+" .. ky.key.a, hl.dsp.submap("windowAction"))

-- mouse
-- Drag windows: mouse
hl.bind(ky.key.alt .. "+" .. dev.mouse.left_b,    hl.dsp.window.drag(),   { mouse = true })
-- Resize window: mouse
hl.bind(ky.key.alt .. "+" .. dev.mouse.right_b,   hl.dsp.window.resize(), { mouse = true })
