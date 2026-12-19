local ky        = require("keybind.keys")
local config    = require("program.configuration")

hl.bind(ky.key.alt .. "+" .. ky.key.f, hl.dsp.submap("system"))

local function restore(cmd)
    return "hyprctl dispatch '" .. "hl.dsp.submap(" .. '"reset"' ..")' && " .. cmd
end

hl.define_submap(
    "system",
    function()
        -- lock screen
        hl.bind(ky.key.f, hl.dsp.exec_cmd(restore("hyprlock --config " .. config.hyprlockConfig)))

        -- suspend
        hl.bind(ky.key.d, hl.dsp.exec_cmd(restore("systemctl suspend")))
 
        -- logout
        hl.bind(ky.key.s, hl.dsp.exit()) -- easy bind
              
        -- reboot
        hl.bind(ky.key.r, hl.dsp.exec_cmd(restore("systemctl reboot")))
        
        -- power off
        hl.bind(ky.key.t, hl.dsp.exec_cmd(restore("systemctl poweroff")))
        
        -- hibernate
        hl.bind(ky.key.g, hl.dsp.exec_cmd(restore("systemctl hibernate")))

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
