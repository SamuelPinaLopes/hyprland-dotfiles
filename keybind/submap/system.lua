local ky        = require("keybind.keys")
local config    = require("program.configuration")

hl.bind(ky.key.alt .. "+" .. ky.key.f, hl.dsp.submap("system"))

hl.define_submap(
    "system",
    function()
        -- lock screen
        hl.bind(ky.key.l, hl.dsp.exec_cmd("hyprlock --config " .. config.hyprlockConfig))

        -- logout
        hl.bind(ky.key.o, hl.dsp.exit()) -- logical bind
        hl.bind(ky.key.e, hl.dsp.exit()) -- easy bind
        
        -- reboot
        hl.bind(ky.key.r, hl.dsp.exec_cmd("systemctl reboot"))
        
        -- suspend
        hl.bind(ky.key.s, hl.dsp.exec_cmd("systemctl suspend"))

        -- hibernate
        hl.bind(ky.key.h, hl.dsp.exec_cmd("systemctl hibernate")) -- logical bind
        hl.bind(ky.key.g, hl.dsp.exec_cmd("systemctl hibernate")) -- easy bind

        -- power off
        hl.bind(ky.key.p, hl.dsp.exec_cmd("systemctl poweroff")) -- logical bind
        hl.bind(ky.key.t, hl.dsp.exec_cmd("systemctl poweroff")) -- easy bind

        -- exit submap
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
