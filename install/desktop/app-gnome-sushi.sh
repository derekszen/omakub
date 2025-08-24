#!/bin/bash

# Gives you previews in the file manager when pressing space
# Only install for GNOME environments
if [[ "$XDG_CURRENT_DESKTOP" == *"GNOME"* ]]; then
  sudo apt install -y gnome-sushi
fi
