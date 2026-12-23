local ky = require("keybind.keys")

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local k = i % 10 -- 10 maps to key 0
    hl.bind(ky.modifier.alt .. "+" .. k, hl.dsp.focus({ workspace = i}))
    hl.bind(ky.modifier.alt .. "+" .. ky.modifier.shift .. "+" .. k, hl.dsp.window.move({ workspace = i }))
end

hl.bind(ky.modifier.alt .. "+" .. ky.modifier.tab, hl.dsp.focus({workspace = "+1"}))
hl.bind(ky.modifier.alt .. "+" .. ky.modifier.shift .. "+" .. ky.modifier.tab, hl.dsp.focus({workspace = "-1"}))
