#!/bin/bash

COMPUTER_MAKER=$(sudo dmidecode -t system | grep 'Manufacturer:' | awk '{print $2}')
SCREEN_RESOLUTION=$(xrandr | grep '*+' | awk '{print $1}')

if [ "$COMPUTER_MAKER" == "Framework" ] && [ "$SCREEN_RESOLUTION" == "2256x1504" ]; then
  # Set text scaling based on desktop environment
  if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
    gsettings set org.gnome.desktop.interface text-scaling-factor 0.8
    gsettings set org.gnome.desktop.interface cursor-size 16
  elif [[ -n "$KDE_FULL_SESSION" ]] || [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]]; then
    # KDE text scaling settings
    kwriteconfig5 --file kdeglobals --group General --key font "Noto Sans,8,-1,5,50,0,0,0,0,0"
  fi
  
  sed -i "s/size = 9/size = 7/g" ~/.config/alacritty/alacritty.toml
fi
