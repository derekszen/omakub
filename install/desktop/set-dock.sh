#!/bin/bash

# Set favorite apps based on desktop environment
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  # Favorite apps for GNOME dock
  apps=(
  	"google-chrome.desktop"
  	"Alacritty.desktop"
  	"Neovim.desktop"
  	"code.desktop"
  	"WhatsApp.desktop"
  	"signal-desktop.desktop"
  	"Zoom.desktop"
  	"spotify.desktop"
  	"steam.desktop"
  	"pinta_pinta.desktop"
  	"md.obsidian.Obsidian.desktop"
  	"Activity.desktop"
  	"Docker.desktop"
  	"Omakub.desktop"
  	"1password.desktop"
  	"org.gnome.Settings.desktop"
  	"org.gnome.Nautilus.desktop"
  	"localsend_app.desktop"
  )

  # Array to hold installed favorite apps
  installed_apps=()

  # Directory where .desktop files are typically stored
  desktop_dirs=(
  	"/var/lib/flatpak/exports/share/applications"
  	"/usr/share/applications"
  	"/usr/local/share/applications"
  	"$HOME/.local/share/applications"
  )

  # Check if a .desktop file exists for each app
  for app in "${apps[@]}"; do
  	for dir in "${desktop_dirs[@]}"; do
  		if [ -f "$dir/$app" ]; then
  			installed_apps+=("$app")
  			break
  		fi
  	done
  done

  # Convert the array to a format suitable for gsettings
  favorites_list=$(printf "'%s'," "${installed_apps[@]}")
  favorites_list="[${favorites_list%,}]"

  # Set the favorite apps
  gsettings set org.gnome.shell favorite-apps "$favorites_list"
elif [[ -n "$KDE_FULL_SESSION" ]] || [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]]; then
  # For KDE, we'll just ensure the applications are installed
  # KDE panel configuration is typically done through System Settings
  echo "KDE panel configuration should be done through System Settings"
fi
