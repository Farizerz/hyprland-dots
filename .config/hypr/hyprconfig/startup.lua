hl.on("hyprland.start", function()
    hl.exec_cmd("$HOME/.config/scripts/system/startup.sh")
    hl.exec_cmd("hypridle")
end)
