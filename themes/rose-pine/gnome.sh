#!/bin/bash

OMAKUB_THEME_COLOR="red"
OMAKUB_THEME_BACKGROUND="rose-pine/background.jpg"

# Set theme based on desktop environment
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  source $OMAKUB_PATH/themes/set-gnome-theme.sh
  gsettings set org.gnome.desktop.interface color-scheme 'prefer-light'
elif [[ -n "$KDE_FULL_SESSION" ]] || [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]]; then
  source $OMAKUB_PATH/themes/set-kde-theme.sh
  # KDE light theme settings would go here if needed
fi
