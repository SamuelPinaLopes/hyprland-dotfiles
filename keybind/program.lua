local ky        = require("keybind.keys")
local program   = require("program.list")

-- open programs
hl.bind(ky.key.alt .. "+" .. ky.key.s, hl.dsp.submap("program"))

-- menu
hl.bind( ky.key.alt .. "+" .. ky.key.space, hl.dsp.exec_cmd(program.menu))
