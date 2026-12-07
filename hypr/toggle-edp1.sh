#!/bin/sh
CONF="$HOME/.config/hypr/hyprland.lua"
if grep -q 'output = "eDP-1", disabled = true' "$CONF"; then
    sed -i 's/hl.monitor({ output = "eDP-1".*/hl.monitor({ output = "eDP-1", mode = "1920x1080@60", position = "-1920x0", scale = 1 })/' "$CONF"
    hyprctl reload
    brightnessctl -q set 50%
else
    sed -i 's/hl.monitor({ output = "eDP-1".*/hl.monitor({ output = "eDP-1", disabled = true })/' "$CONF"
    hyprctl reload
    sleep 0.2
    brightnessctl -q set 0%
    hyprctl dispatch 'hl.dsp.dpms({ state = "off", monitor = "eDP-1" })'
fi
