#!/bin/bash

WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

# Buat wallpaper directory kalau belum ada
mkdir -p "$WALLPAPER_DIR"

# Pilih wallpaper dengan rofi + preview
selected=$(ls "$WALLPAPER_DIR" | rofi -dmenu -i -p "Select Wallpaper")

if [ -n "$selected" ]; then
    wallpaper_path="$WALLPAPER_DIR/$selected"
    
    # Set wallpaper dengan hyprpaper
    hyprctl hyprpaper unload all
    hyprctl hyprpaper preload "$wallpaper_path"
    hyprctl hyprpaper wallpaper ",$wallpaper_path"
    
    # Simpan ke config
    echo "preload = $wallpaper_path" > ~/.config/hypr/hyprpaper.conf
    echo "wallpaper = ,$wallpaper_path" >> ~/.config/hypr/hyprpaper.conf
    echo "splash = false" >> ~/.config/hypr/hyprpaper.conf
    echo "ipc = on" >> ~/.config/hypr/hyprpaper.conf
    
    notify-send "Wallpaper Changed" "Set to: $selected"
fi
