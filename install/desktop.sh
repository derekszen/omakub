#!/bin/bash

# Run desktop installers based on desktop environment
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  # Run all desktop installers for GNOME
  for installer in ~/.local/share/omakub/install/desktop/*.sh; do
    # Skip KDE-specific scripts
    if [[ "$installer" != *"set-kde-"* ]] && [[ "$installer" != *"app-dolphin.sh" ]] && [[ "$installer" != *"app-konsole.sh" ]] && [[ "$installer" != *"app-kate.sh" ]] && [[ "$installer" != *"app-kde-previews.sh" ]]; then
      source $installer
    fi
  done
elif [[ -n "$KDE_FULL_SESSION" ]] || [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]]; then
  # Run desktop installers for KDE
  for installer in ~/.local/share/omakub/install/desktop/*.sh; do
    # Skip GNOME-specific scripts
    if [[ "$installer" != *"set-gnome-"* ]] && [[ "$installer" != *"app-gnome-"* ]] && [[ "$installer" != *"ulauncher.sh"* ]]; then
      source $installer
    fi
  done
fi

# Logout to pickup changes
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  gum confirm "Ready to reboot for all settings to take effect?" && sudo reboot
elif [[ -n "$KDE_FULL_SESSION" ]] || [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]]; then
  gum confirm "Ready to logout for all KDE settings to take effect?" && qdbus org.kde.ksmserver /KSMServer logout 0 0 0
fi
