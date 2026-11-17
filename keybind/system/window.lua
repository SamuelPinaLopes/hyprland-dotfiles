local ky  = require("keybind.keys")
local dev = require("device.list")
require("keybind.submap.main")
-- syntax: hl.bind("key to press", hl.dsp.submap("name of your submap"))


-- close window
hl.bind(ky.key.alt .. " + W", hl.dsp.window.close())
-- local closeWindowBind =
-- closeWindowBind:set_enabled(false)

-- move window submap
hl.bind(ky.key.alt .. "+" .. ky.key.a, hl.dsp.submap("moveWindow"))
hl.bind(ky.key.alt .. "+" .. ky.key.f, hl.dsp.submap("moveToWorkspace"))
hl.bind(ky.key.alt .. "+" .. ky.key.z, hl.dsp.submap("moveToMonitor"))

-- resize windows
hl.bind(ky.key.alt .. "+" .. ky.key.d, hl.dsp.submap("resizeWindow"))

-- windows focus
hl.bind(ky.key.alt .. "+" .. ky.key.s, hl.dsp.submap("moveFocus"))

-- mouse
-- Drag windows: mouse
hl.bind(ky.key.alt .. "+" .. dev.mouse.left_b,    hl.dsp.window.drag(),   { mouse = true })
-- Resize window: mouse
hl.bind(ky.key.alt .. "+" .. dev.mouse.right_b,   hl.dsp.window.resize(), { mouse = true })
