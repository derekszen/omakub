#!/bin/bash

# Only install ulauncher for GNOME
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  gpg --keyserver keyserver.ubuntu.com --recv 0xfaf1020699503176
  gpg --export 0xfaf1020699503176 | sudo tee /usr/share/keyrings/ulauncher-archive-keyring.gpg >/dev/null
  echo "deb [signed-by=/usr/share/keyrings/ulauncher-archive-keyring.gpg] http://ppa.launchpad.net/agornostal/ulauncher/ubuntu noble main" | sudo tee /etc/apt/sources.list.d/ulauncher-noble.list

  sudo apt update -y
  sudo apt install -y ulauncher

  # Start ulauncher to have it populate config before we overwrite
  mkdir -p ~/.config/autostart/
  cp ~/.local/share/omakub/configs/ulauncher.desktop ~/.config/autostart/ulauncher.desktop
  gtk-launch ulauncher.desktop >/dev/null 2>&1
  sleep 2 # ensure enough time for ulauncher to set defaults
  cp ~/.local/share/omakub/configs/ulauncher.json ~/.config/ulauncher/settings.json
elif [[ -n "$KDE_FULL_SESSION" ]] || [[ "$XDG_CURRENT_DESKTOP" == *"KDE"* ]]; then
  # For KDE, we ensure KRunner is properly configured
  # KRunner is typically already installed with KDE Plasma
  
  # Enable KRunner in autostart
  mkdir -p ~/.config/autostart/
  cat <<EOF >~/.config/autostart/org.kde.krunner.desktop
[Desktop Entry]
Exec=krunner
Name=KRunner
Icon=krunner
Type=Application
X-KDE-autostart-phase=1
X-KDE-AllowToBeDragged=false
X-KDE-AllowToMakeInvisible=false
X-KDE-autostart-condition=krunnerctl:FreeFloating
X-KDE-noDisplay=true
EOF

  # Configure KRunner hotkey to Meta+Space (equivalent to GNOME Ulauncher)
  kwriteconfig5 --file kglobalshortcutsrc --group krunner --key __active "Meta+Space,Meta+Space,Search"

  # Reload KRunner to apply changes
  qdbus org.kde.krunner /KRunner reloadConfiguration 2>/dev/null || true
fi
