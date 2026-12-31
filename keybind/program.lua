local ky        = require("keybind.keys")
local program   = require("program.list")

-- menu
hl.bind(ky.modifier.alt .. "+" .. ky.key.space, hl.dsp.exec_cmd(program.menu))

-- screenshot
local dir = " --output-dir ~/Pictures/screenshots"
local additional = " --cursor --notify"
hl.bind(ky.fnkey.f11, hl.dsp.exec_cmd("hyprscreenshot " .. additional .. dir))
