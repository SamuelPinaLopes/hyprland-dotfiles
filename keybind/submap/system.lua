local ky        = require("keybind.keys")
local config    = require("program.configuration")
require("keybind.function.main")

hl.bind(ky.modifier.alt .. "+" .. ky.key.f, hl.dsp.submap("system"))

hl.define_submap(
    "system",
    function()
        -- lock screen
        hl.bind(ky.key.f, hl.dsp.exec_cmd(closeSubmap("hyprlock --config " .. config.hyprlockConfig)))

        -- suspend
        hl.bind(ky.key.d, hl.dsp.exec_cmd(closeSubmap("systemctl suspend")))
 
        -- logout
        hl.bind(ky.key.s, hl.dsp.exec_cmd(closeSubmap("hyprshutdown")))
              
        -- reboot
        hl.bind(ky.key.a, hl.dsp.exec_cmd(closeSubmap('hyprshutdown --post-cmd "systemctl reboot"')))
        
        -- power off
        hl.bind(ky.key.t, hl.dsp.exec_cmd(closeSubmap('hyprshutdown --post-cmd "systemctl poweroff"')))
        
        -- hibernate
        hl.bind(ky.key.g, hl.dsp.exec_cmd(closeSubmap("systemctl hibernate")))

        -- reload system configuration
        local hyprland = " hyprctl reload "
        local script = " /usr/bin/python " .. os.getenv("HOME") .. "/hypr/assets/script/check/waybar.py "
        local waybar = script .. " waybar --config " .. config.waybar.config .. " --style " .. config.waybar.style
        hl.bind(ky.modifier.shift .. "+" .. ky.key.r, hl.dsp.exec_cmd(closeSubmap(hyprland .. " && " .. waybar)))

        -- exit submap
        hl.bind(ky.modifier.esc, hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset"))
    
    end
)
