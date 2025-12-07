#!/bin/bash

# Get current wallpaper
WALLPAPER=$(grep "wallpaper" ~/.config/hypr/hyprpaper.conf | cut -d'=' -f2 | cut -d',' -f2 | xargs)

# Lock with effects
if [ -f "$WALLPAPER" ]; then
    swaylock --screenshots --effect-blur 7x5 --effect-vignette 0.5:0.5 --clock --indicator
else
    swaylock --screenshots --effect-blur 7x5 --effect-vignette 0.5:0.5 --clock --indicator
fi
