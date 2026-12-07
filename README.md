# Hyprland Dotfiles (Fedora 44)

My Wayland setup on **Fedora Workstation 44**, built around **Hyprland 0.57.2** using its native Lua configuration (`hyprland.lua`).

*Note: This repository is a work in progress.*

## Stack

- **OS:** Fedora Workstation 44
- **Compositor:** Hyprland (`0.57.2` with Lua API)
- **Bar:** Waybar
- **Launcher:** Rofi / Wofi
- **Terminal:** Kitty (with Fish shell)
- **Wallpaper:** swww
- **Notifications:** dunst
- **Screenshots:** grim + slurp + wl-clipboard + flameshot

## Structure

```
~/.config/
├── hypr/
│   ├── hyprland.lua        # Main Hyprland configuration
│   ├── edp1.lua            # Internal display state
│   └── toggle-edp1.sh      # Laptop display toggle script
├── waybar/
│   ├── config.jsonc        # Bar layout and modules
│   ├── style.css           # Bar styling
│   └── scripts/
│       ├── media.sh        # Now-playing media script
│       └── wifi-menu.sh    # Wi-Fi menu script
├── wofi/
│   ├── config
│   └── menu.css
└── xdg-desktop-portal/
    └── hyprland-portals.conf
```

## Basic Keybinds

`SUPER` is set as the main modifier.

- `SUPER + Q` / `SUPER + Enter` — Terminal (`kitty`)
- `SUPER + W` — Browser (`firefox`)
- `SUPER + E` — File manager (`nautilus`)
- `SUPER` (tap) / `SUPER + R` — App launcher
- `CTRL + Q` — Close window
- `SUPER + D` — Toggle floating
- `SUPER + F` — Fullscreen
- `SUPER + F9` — Toggle laptop display (`eDP-1`)
- `Print` — Region screenshot to clipboard
- `SUPER + [0-9]` — Switch workspaces
- `SUPER + M` — Exit Hyprland

## Setup Notes (Fedora 44)

1. Enable COPR and install Hyprland:
   ```bash
   sudo dnf copr enable ashbuk/Hyprland-Fedora
   sudo dnf install hyprland xdg-desktop-portal-hyprland xdg-desktop-portal-gtk
   ```

2. Install core utilities:
   ```bash
   sudo dnf install kitty waybar rofi-wayland wofi dunst swww grim slurp wl-clipboard brightnessctl playerctl btop
   ```

3. Make helper scripts executable:
   ```bash
   chmod +x ~/.config/hypr/toggle-edp1.sh ~/.config/waybar/scripts/*.sh
   ```
