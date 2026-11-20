local ky = require("keybind.keys")
local dev= require("device.list")

-- resize windows
hl.define_submap(
    "resizeWindow",
    function() -- window?, x, y, relative?

        hl.bind(ky.key.f, hl.dsp.window.resize({x = 40, y = 0, relative = true}), {repeating = true}) -- right
        hl.bind(ky.key.a, hl.dsp.window.resize({x = -40, y = 0, relative = true}), {repeating = true}) -- left
        hl.bind(ky.key.d, hl.dsp.window.resize({x = 0, y = -20, relative = true}), {repeating = true}) -- up
        hl.bind(ky.key.s, hl.dsp.window.resize({x = 0, y = 20, relative = true}), {repeating = true}) -- down

        -- restore to normal behavior
        hl.bind(ky.key.esc, hl.dsp.submap("reset")) -- came back to normal behavior
        hl.bind("catchall", hl.dsp.submap("reset")) -- came back to normal if any UNKNOWN key is pressed

    end
)

-- move windows around
hl.define_submap(
    "moveWindow",
    function() -- window?, direction/workspace/monitor/x, y, group_aware?/follow?/relative?
        hl.bind(ky.key.f, hl.dsp.window.move({direction = "right"})) -- right
        hl.bind(ky.key.a, hl.dsp.window.move({direction = "left"})) -- left
        hl.bind(ky.key.d, hl.dsp.window.move({direction = "up"})) -- up
        hl.bind(ky.key.s, hl.dsp.window.move({direction = "down"})) -- down

        -- restore to normal behavior
        hl.bind(ky.key.esc, hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset")) -- came back to normal if any UNKNOWN key is pressed

    end
)

-- move windows to another workspace
hl.define_submap(
    "moveToWorkspace",
    function() -- move({ window?, workspace, follow? })
        -- moves window and focus
        for index = 1, 9, 1 do
            hl.bind(tostring(index), hl.dsp.window.move({workspace = index, follow = true}))
        end
        -- only moves the window and keeps focus on current workspace
        for index = 1, 9, 1 do
            hl.bind(ky.key.alt .. "+" .. tostring(index), hl.dsp.window.move({workspace = index, follow = false}))
        end

        hl.bind(ky.key.esc, hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset"))

    end
)
-- follow? meaning:
-- follow = false: Sends the window to the target workspace in the background, while you stay on your current workspace.
-- follow = true: Sends the window to the target workspace and immediately switches your view and focus to that workspace.

-- move windows to another monitor
hl.define_submap(
    "moveToMonitor",
    function() -- move({ window?, monitor, follow? })	
        -- moves window and focus to anothe monitor
        for index = 1, 9, 1 do
            hl.bind(tostring(index), hl.dsp.window.move({monitor = dev.hdmi, follow = true}))
        end
        -- only moves the window and keeps focus on current monitor
        for index = 1, 9, 1 do
            hl.bind(ky.key.alt .. "+" .. tostring(index), hl.dsp.window.move({monitor = dev.hdmi, follow = false}))
        end
        
        hl.bind(ky.key.esc, hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset"))

    end
)

-- change focus
hl.define_submap(
    "moveFocus",
    function() -- direction/moitor/workspace/window/urgent_or_last, on_current_monitor/last
        hl.bind(ky.key.f, hl.dsp.focus({direction = "right"})) -- right
        hl.bind(ky.key.a, hl.dsp.focus({direction = "left"})) -- left
        hl.bind(ky.key.d, hl.dsp.focus({direction = "up"})) -- up
        hl.bind(ky.key.s, hl.dsp.focus({direction = "down"})) -- down

        -- restore to normal behavior
        hl.bind(ky.key.esc, hl.dsp.submap("reset"))
        hl.bind("catchall", hl.dsp.submap("reset")) -- came back to normal if any UNKNOWN key is pressed

    end
)
