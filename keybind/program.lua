local ky        = require("keybind.keys")
local program   = require("program.list")

-- menu
hl.bind(ky.modifier.alt .. "+" .. ky.key.space, hl.dsp.exec_cmd(program.menu))

-- screenshot
local dir = " --output-dir ~/pictures/screenshots"
local additional = " --cursor --notify"
hl.bind(ky.fkey.f7, hl.dsp.exec_cmd("hyprscreenshot " .. additional .. dir))
hl.bind(ky.fkey.f11, hl.dsp.exec_cmd("hyprscreenshot " .. additional .. dir))
