#!/bin/bash

envsubst < ~/.local/share/omakub/configs/xcompose > ~/.XCompose
ibus restart

# Set compose key based on desktop environment
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  gsettings set org.gnome.desktop.input-sources xkb-options "['compose:caps']"
elif [[ -n "$KDE_FULL_SESSION" ]] || [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]]; then
  # For KDE, we can set the compose key through kwriteconfig5
  kwriteconfig5 --file kxkbrc --group Layout --key options "grp:alt_shift_toggle,compose:caps"
  # Reload KDE keyboard settings
  qdbus org.kde.keyboard /Keyboard setLayouts >/dev/null 2>&1 || true
fi
