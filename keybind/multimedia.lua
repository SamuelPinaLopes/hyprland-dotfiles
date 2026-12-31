local ky = require("keybind.keys")

-- Laptop multimedia keys for volume
hl.bind( ky.fnkey.f3, hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"), { locked = true, repeating = true })
hl.bind( ky.fnkey.f2, hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),      { locked = true, repeating = true })
hl.bind( ky.fnkey.f1, hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true })

-- microphone
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

-- screen brightness
hl.bind( ky.fnkey.f5, hl.dsp.exec_cmd("brightnessctl -n2 set 2%+"), { locked = true, repeating = true })
hl.bind( ky.fnkey.f4, hl.dsp.exec_cmd("brightnessctl -n2 set 2%-"), { locked = true, repeating = true })
