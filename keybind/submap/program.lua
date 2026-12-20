local ky        = require("keybind.keys")
local dev       = require("device.list")
local program   = require("program.list")

hl.bind(ky.key.alt .. "+" .. ky.key.s, hl.dsp.submap("program"))

local function autoclose(cmd)
    return "hyprctl dispatch '" .. 'hl.dsp.submap("' .. "reset" .. '")' .. "' && " .. cmd
end

hl.define_submap(
    "program",
    function()
        -- terminal
        hl.bind(ky.key.t, hl.dsp.exec_cmd(autoclose(program.terminal)))
        hl.bind(ky.key.shift .. "+" .. ky.key.t, hl.dsp.exec_cmd(program.terminal))

        -- file manager
        hl.bind(ky.key.e, hl.dsp.exec_cmd(autoclose(program.filemanager)))
        hl.bind(ky.key.shift .. "+" .. ky.key.e, hl.dsp.exec_cmd(autoclose(program.filemanager)))

        -- firefox
        hl.bind(ky.key.f, hl.dsp.exec_cmd(autoclose(program.firefox)))
        hl.bind(ky.key.shift .. "+" .. ky.key.f, hl.dsp.exec_cmd(autoclose(program.firefox)))

        -- zen browser
        hl.bind(ky.key.z, hl.dsp.exec_cmd(autoclose(program.zen)))
        hl.bind(ky.key.shift .. "+" .. ky.key.z, hl.dsp.exec_cmd(autoclose(program.zen)))

        -- brave browser
        hl.bind(ky.key.b, hl.dsp.exec_cmd(autoclose(program.brave)))
        hl.bind(ky.key.shift .. "+" .. ky.key.b, hl.dsp.exec_cmd(autoclose(program.brave)))

        -- zed code editor
        hl.bind(ky.key.shift .. "+" .. ky.key.z, hl.dsp.exec_cmd(autoclose(program.zed)))

        -- restore to ormal behaviour
        hl.bind(ky.key.esc, hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset"))
        hl.bind(ky.key.alt .. "+" .. ky.key.w, hl.dsp.submap("reset"))

    end
)
