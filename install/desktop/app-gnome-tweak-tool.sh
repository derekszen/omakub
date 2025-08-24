#!/bin/bash

# Only install gnome-tweak-tool for GNOME environments
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  sudo apt install -y gnome-tweak-tool
fi
