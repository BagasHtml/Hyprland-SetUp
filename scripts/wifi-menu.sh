#!/bin/bash

# Rescan untuk update list
nmcli device wifi rescan >/dev/null 2>&1
sleep 1

# Get WiFi list dengan icon
wifi_list=$(nmcli -t -f active,ssid,signal,security dev wifi | \
    grep -v '^yes' | \
    awk -F: '{
        signal=$3;
        icon="󰤟";
        if(signal >= 75) icon="󰤨";
        else if(signal >= 50) icon="󰤥";
        else if(signal >= 25) icon="󰤢";
        
        security=$4;
        lock="";
        if(security != "" && security != "--") lock="󰌾";
        
        printf "%s %s  %s%% %s\n", icon, $2, signal, lock
    }' | sort -k3 -nr)

# Cek kalau ga ada WiFi
if [ -z "$wifi_list" ]; then
    notify-send "WiFi" "No networks found" -i network-wireless-offline
    exit 1
fi

# Show in rofi
chosen=$(echo "$wifi_list" | rofi -dmenu -i -p "📶 Select WiFi" -theme ~/.config/rofi/wifi.rasi)

if [ -n "$chosen" ]; then
    # Extract SSID (tanpa icon & percentage)
    ssid=$(echo "$chosen" | awk '{print $2}')
    
    # Check if network needs password
    security=$(nmcli -t -f ssid,security dev wifi | grep "^$ssid:" | cut -d: -f2)
    
    if [ "$security" != "--" ] && [ "$security" != "" ]; then
        password=$(rofi -dmenu -password -p "🔐 Password for $ssid" -theme ~/.config/rofi/wifi.rasi)
        
        if [ -n "$password" ]; then
            result=$(nmcli device wifi connect "$ssid" password "$password" 2>&1)
        fi
    else
        result=$(nmcli device wifi connect "$ssid" 2>&1)
    fi
    
    # Show result
    if [ $? -eq 0 ]; then
        notify-send "WiFi Connected" "Successfully connected to $ssid" -i network-wireless
    else
        notify-send "WiFi Error" "Failed to connect to $ssid" -i network-wireless-error
    fi
fi
