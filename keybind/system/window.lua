local ky        = require("keybind.keys")
local dev       = require("device.list")
require("keybind.submap.main")

-- close window
local closeWindowBind = hl.bind(ky.key.alt .. " + W", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)

-- move window submap
-- syntax: hl.bind("key to press", hl.dsp.submap("name of your submap"))
hl.bind(ky.key.alt .. "+" .. ky.key.a, hl.dsp.submap("moveWindow"))
hl.bind(ky.key.alt .. "+" .. ky.key.s, hl.dsp.submap("moveFocus"))
hl.bind(ky.key.alt .. "+" .. ky.key.d, hl.dsp.submap("resizeWindow"))

-- mouse
-- Drag windows: mouse
hl.bind(ky.key.alt .. "+" .. dev.mouse.left_b,    hl.dsp.window.drag(),   { mouse = true })
-- Resize window: mouse
hl.bind(ky.key.alt .. "+" .. dev.mouse.right_b,   hl.dsp.window.resize(), { mouse = true })
