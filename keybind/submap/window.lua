local ky    = require("keybind.keys")
local dev   = require("device.list")

hl.bind(ky.key.alt .. "+" .. ky.key.a, hl.dsp.submap("windowAction"))

hl.define_submap(
    "windowAction",
    function() 
    
        -- (resize window) window?, x, y, relative?
        hl.bind(ky.key.v, hl.dsp.window.resize({x = 40, y = 0, relative = true}), {repeating = true}) -- right
        hl.bind(ky.key.z, hl.dsp.window.resize({x = -40, y = 0, relative = true}), {repeating = true}) -- left
        hl.bind(ky.key.c, hl.dsp.window.resize({x = 0, y = -20, relative = true}), {repeating = true}) -- up
        hl.bind(ky.key.x, hl.dsp.window.resize({x = 0, y = 20, relative = true}), {repeating = true}) -- down

        -- move window
        hl.bind(ky.key.r, hl.dsp.window.move({direction = "right"})) -- right
        hl.bind(ky.key.q, hl.dsp.window.move({direction = "left"})) -- left
        hl.bind(ky.key.e, hl.dsp.window.move({direction = "up"})) -- up
        hl.bind(ky.key.w, hl.dsp.window.move({direction = "down"})) -- down

        -- move focus on windows
        hl.bind(ky.key.f, hl.dsp.focus({direction = "right"})) -- right
        hl.bind(ky.key.a, hl.dsp.focus({direction = "left"})) -- left
        hl.bind(ky.key.d, hl.dsp.focus({direction = "up"})) -- up
        hl.bind(ky.key.s, hl.dsp.focus({direction = "down"})) -- down

        -- (move to workspace) moves window and focus
        for index = 1, 9, 1 do
            hl.bind(tostring(index), hl.dsp.window.move({workspace = index, follow = true}))
        end
            -- only moves the window and keeps focus on current workspace
        for index = 1, 9, 1 do
            hl.bind(ky.key.alt .. "+" .. tostring(index), hl.dsp.window.move({workspace = index, follow = false}))
        end
        
        -- (move to monitor) moves window and focus to anothe monitor
        for index = 1, 9, 1 do
            hl.bind(ky.key.ctrl .. "+" .. tostring(index), hl.dsp.window.move({monitor = dev.hdmi, follow = true}))
        end
            -- only moves the window and keeps focus on current monitor
        for index = 1, 9, 1 do
            hl.bind(ky.key.ctrl .. "+" .. ky.key.shift .. "+" .. tostring(index), hl.dsp.window.move({monitor = dev.hdmi, follow = false}))
        end


        -- restore to normal behaviour
        hl.bind(ky.key.esc, hl.dsp.submap("reset")) -- came back to normal behavior
        hl.bind("catchall", hl.dsp.submap("reset")) -- came back to normal if any UNKNOWN key is pressed
    end
)

-- Notes:
-- follow? meaning:
-- follow = false: Sends the window to the target workspace in the background, while you stay on your current workspace.
-- follow = true: Sends the window to the target workspace and immediately switches your view and focus to that workspace.

-- move windows to another workspace
-- move({ window?, workspace, follow? })

-- move windows to another monitor
-- move({ window?, monitor, follow? })	

-- change focus
-- direction/moitor/workspace/window/urgent_or_last, on_current_monitor/last
