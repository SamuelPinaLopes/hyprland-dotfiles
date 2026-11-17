local ky = require("keybind.keys")

-- first keyboard key row: resize windows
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

-- second row: move windows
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

-- third row: change focus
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
