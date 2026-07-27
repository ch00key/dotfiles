# Arch Linux Dotfiles

![Terminal Showcase](screenshot.png)

Configuration files for Arch Linux, uploaded primarily for my own convenience to quickly deploy a customized working environment on a new machine.

## Overview

These dotfiles provide a customized terminal experience centered around the Fish shell, utilizing modern Rust-based CLI utilities and direct image rendering.

### Configurations Included

* **Fish:** Includes environment variables, customized aliases, and a dynamic greeting function.
* **Fastfetch:** Customized JSON configuration utilizing the `kitty-direct` image protocol for rendering high-resolution logos.
* **Starship:** A fast, customizable cross-shell prompt with Git status integration.

### Packages & Dependencies

The included bootstrap script automatically pulls and installs the following dependencies via `pacman` and an AUR helper (`yay` or `paru`):

* **Core:** `fish`, `fastfetch`, `starship`
* **CLI Utilities:** `eza` (ls replacement), `bat` (cat replacement), `zoxide` (cd replacement), `nano`
* **Terminal & Fonts:** `kitty`, `ttf-jetbrains-mono-nerd`
* **AUR:** `rate-mirrors-bin`

## Installation

The automated script will install required packages, create configuration directories, copy the files into their respective locations, and set Fish as the default shell.

```bash
# Clone the repository
git clone [https://github.com/ch00key/dotfiles.git](https://github.com/ch00key/dotfiles.git) ~/dotfiles

# Navigate to the directory
cd ~/dotfiles

# Make the installation script executable
chmod +x install.sh

# Run the script
./install.sh
```

Once the installation is complete, restart the terminal emulator to apply all changes. The `~/dotfiles` directory can be safely removed afterward.

## License

This project is licensed under the GNU General Public License v3.0 (GPL-3.0). See the `LICENSE` file for details.
