local program   = require("program.list")
local config    = require("program.configuration")

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/
-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function () 
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)

hl.on(
    "hyprland.start",
    function ()
        hl.exec_cmd(program.terminal)
        hl.exec_cmd("input-remapper-control --command autoload")
        hl.exec_cmd("hypridle --config " .. config.hypridleConfig)
        hl.exec_cmd("hyprpaper --config " .. config.hyprpaperConfig)
        hl.exec_cmd("waybar --config " .. config.waybar.config .. " --style " .. config.waybar.style)
        hl.exec_cmd("$HOME/hypr/ui/bar/setting/waybar_auto_hide/target/release/waybar_auto_hide &")
    end
)
