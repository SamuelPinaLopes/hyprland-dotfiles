local ky        = require("keybind.keys")
local program   = require("program.list")

-- menu
hl.bind(ky.modifier.alt .. "+" .. ky.key.space, hl.dsp.exec_cmd(program.menu))
