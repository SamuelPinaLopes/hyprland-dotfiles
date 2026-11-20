local ky        = require("keybind.keys")
local dev       = require("device.list")
local config    = require("program.configuration")

hl.define_submap(
    "system",
    function()
        -- lock screen
        hl.bind(ky.key.L, hl.dsp.exec_cmd("hyprlock --config " .. config.hyprlockconfig))

        -- logout
        hl.bind(ky.key.o, hl.dsp.exit())
        
        -- reboot
        hl.bind(ky.key.r, hl.dsp.exec_cmd("systemctl reboot"))
        
        -- suspend
        hl.bind(ky.key.s, hl.dsp.exec_cmd("systemctl suspend"))

        -- hibernate
        hl.bind(ky.key.h, hl.dsp.exec_cmd("systemctl hibernate"))

        -- power off
        hl.bind(ky.key.p, hl.dsp.exec_cmd("systemctl poweroff"))

        hl.bind(ky.key.esc, hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset"))
    
    end
)
-- possible actions list:
-- Lock screen
-- Suspend
-- Hibernate
-- Reboot
-- Power off
-- Logout
