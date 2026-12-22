local ky        = require("keybind.keys")
local config    = require("program.configuration")
require("keybind.function.main")

hl.bind(ky.key.alt .. "+" .. ky.key.f, hl.dsp.submap("system"))

hl.define_submap(
    "system",
    function()
        -- lock screen
        hl.bind(ky.key.f, hl.dsp.exec_cmd(closeSubmap("hyprlock --config " .. config.hyprlockConfig)))

        -- suspend
        hl.bind(ky.key.d, hl.dsp.exec_cmd(closeSubmap("systemctl suspend")))
 
        -- logout
        hl.bind(ky.key.s, hl.dsp.exit()) -- easy bind
              
        -- reboot
        hl.bind(ky.key.r, hl.dsp.exec_cmd(closeSubmap("systemctl reboot")))
        
        -- power off
        hl.bind(ky.key.t, hl.dsp.exec_cmd(closeSubmap("systemctl poweroff")))
        
        -- hibernate
        hl.bind(ky.key.g, hl.dsp.exec_cmd(closeSubmap("systemctl hibernate")))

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
