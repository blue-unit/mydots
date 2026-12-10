-- ~/.config/hypr/modules/autostart.lua
hl.on("hyprland.start", function()
    -- Core desktop services
    hl.exec_cmd("dunst")
    hl.exec_cmd("/usr/libexec/polkit-gnome-authentication-agent-1")

    -- Wayle panel (delay ensures D-Bus/Wayland session is ready)
    hl.exec_cmd("sleep 1 && wayle panel start")

    -- Animated Wallpaper Transitions
    hl.exec_cmd("swww-daemon")
    hl.exec_cmd("sleep 1 && swww img /home/himansh/Pictures/DesktopWallpapers/newpaper.jpg --transition-type wipe")
end)
