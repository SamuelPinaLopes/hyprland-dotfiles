local ky        = require("keybind.keys")
local program   = require("program.list")
require("keybind.function.main")

hl.bind(ky.modifier.alt .. "+" .. ky.key.s, hl.dsp.submap("program"))

hl.define_submap(
    "program",
    function()
        -- terminal
        hl.bind(ky.key.t, hl.dsp.exec_cmd(closeSubmap(program.terminal)))
        hl.bind(ky.modifier.shift .. "+" .. ky.key.t, hl.dsp.exec_cmd(program.terminal))

        -- file manager
        hl.bind(ky.key.e, hl.dsp.exec_cmd(closeSubmap(program.filemanager)))
        hl.bind(ky.modifier.shift .. "+" .. ky.key.e, hl.dsp.exec_cmd(program.filemanager))

        -- firefox
        hl.bind(ky.key.f, hl.dsp.exec_cmd(closeSubmap(program.firefox)))
        hl.bind(ky.modifier.shift .. "+" .. ky.key.f, hl.dsp.exec_cmd(program.firefox))

        -- zen browser
        hl.bind(ky.key.z, hl.dsp.exec_cmd(closeSubmap(program.zen)))
        hl.bind(ky.modifier.shift .. "+" .. ky.key.z, hl.dsp.exec_cmd(program.zen))

        -- brave browser
        hl.bind(ky.key.b, hl.dsp.exec_cmd(closeSubmap(program.brave)))
        hl.bind(ky.modifier.shift .. "+" .. ky.key.b, hl.dsp.exec_cmd(closeSubmap(program.brave)))

        -- zed code editor
        hl.bind(ky.modifier.shift .. "+" .. ky.key.z, hl.dsp.exec_cmd(closeSubmap(program.zed)))

        -- Steam Games
        hl.bind(ky.key.s, hl.dsp.exec_cmd(closeSubmap("flatpak run " .. program.steam)))
        hl.bind(ky.modifier.shift .. "+" .. ky.key.s, hl.dsp.exec_cmd(closeSubmap("flatpak kill " .. program.steam)))

        -- Audacity
        hl.bind(ky.key.a, hl.dsp.exec_cmd(closeSubmap(program.audacity)))
        
        -- localsend
        hl.bind(ky.key.d, hl.dsp.exec_cmd(closeSubmap(program.localsend)))

        -- restore to normal behaviour
        hl.bind(ky.modifier.esc, hl.dsp.submap("reset"))
        hl.bind(ky.modifier.alt .. "+" .. ky.key.w, hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset"))

    end
)
