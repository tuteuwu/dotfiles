#!/bin/bash

sudo pacman -S --needed git hyprland xdg-desktop-portal-hyprland khyprpolkitagent hyprcursor kitty dolphin wofi ttf-ibm-plex ttf-nerd-fonts-symbols-mono mako swaybg

yay -S --needed hyprshot hyprpicker

git clone --bare https://github.com/tuteuwu/dotfiles.git "$HOME/.cfg"

echo "alias config='git --git-dir=\$HOME/.cfg --work-tree=\$HOME'" >> "$HOME/.bashrc"

git --git-dir="$HOME/.cfg" --work-tree="$HOME" checkout

git --git-dir="$HOME/.cfg" --work-tree="$HOME" config --local status.showUntrackedFiles no
