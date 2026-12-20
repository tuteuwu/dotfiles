#!/bin/bash

sudo pacman -S --needed git hyprland xdg-desktop-portal-hyprland hyprpolkitagent hyprcursor hyprshot hyprpicker kitty dolphin wofi ttf-ibm-plex ttf-nerd-fonts-symbols-mono mako swaybg

git clone --bare https://github.com/tuteuwu/dotfiles.git "$HOME/.cfg"

git --git-dir="$HOME/.cfg" --work-tree="$HOME" checkout

git --git-dir="$HOME/.cfg" --work-tree="$HOME" config --local status.showUntrackedFiles no
