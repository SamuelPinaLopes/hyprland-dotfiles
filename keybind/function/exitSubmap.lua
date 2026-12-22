function closeSubmap(cmd)
    return "hyprctl dispatch '" .. "hl.dsp.submap(" .. '"reset"' ..")' && " .. cmd
end
