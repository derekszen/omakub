#!/bin/bash

OMAKUB_THEME_COLOR="purple"
OMAKUB_THEME_BACKGROUND="tokyo-night/background.jpg"

# Set theme based on desktop environment
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  source $OMAKUB_PATH/themes/set-gnome-theme.sh
elif [[ -n "$KDE_FULL_SESSION" ]] || [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]]; then
  source $OMAKUB_PATH/themes/set-kde-theme.sh
fi
