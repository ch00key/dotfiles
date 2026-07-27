#!/bin/bash

set -e

echo "==> Starting dotfiles installation..."

echo "==> Installing core packages..."
sudo pacman -S --needed --noconfirm fish fastfetch starship eza bat zoxide nano kitty ttf-jetbrains-mono-nerd

if command -v yay &> /dev/null; then
    echo "==> Installing AUR dependencies (yay)..."
    yay -S --needed --noconfirm rate-mirrors-bin
elif command -v paru &> /dev/null; then
    echo "==> Installing AUR dependencies (paru)..."
    paru -S --needed --noconfirm rate-mirrors-bin
else
    echo "==> WARNING: Neither 'yay' nor 'paru' found. Skipping AUR dependencies."
fi

echo "==> Creating configuration directories..."
mkdir -p ~/.config/fish/functions
mkdir -p ~/.config/fish/conf.d
mkdir -p ~/.config/fish/completions
mkdir -p ~/.config/fastfetch/logos

echo "==> Copying configuration files..."
cp -r fish/config.fish ~/.config/fish/
cp -r fish/functions/* ~/.config/fish/functions/
cp -r fastfetch/config.jsonc ~/.config/fastfetch/
cp -r fastfetch/logos/* ~/.config/fastfetch/logos/
cp -r starship/starship.toml ~/.config/

CURRENT_SHELL=$(basename "$SHELL")
if [ "$CURRENT_SHELL" != "fish" ]; then
    echo "==> Changing default shell to fish..."
    chsh -s "$(which fish)"
fi

echo "==> Installation completed successfully. Restart terminal to apply changes."
