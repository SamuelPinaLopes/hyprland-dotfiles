# Hyprland Dotfiles

## My personal **Hyprland configuration.**

This repository contains my Hyprland setup, configurations, and customizations as I build and improve my Linux desktop environment over time.

It's an ongoing project where I keep track of the changes I make, experiment with new ideas, and document what I learn along the way.

Things will change, configurations will evolve, and not everything will be perfect. That's part of the process.

Feel free to explore, take inspiration, or use anything you find useful.

## Installation

### Important Notes

- A file link called `hypr` was used in this repo *for now*. **Note** that all paths and configuration files is **using this link** in this repo.

- Make sure you have *python* and *git* **installed before running this** in your system.

- In this waybar configuration there's only **pulseaudio** settings. If you're using something different please change the following files:
    - hypr/ui/bar/setting/module/audio.jsonc
    - hypr/ui/bar/look/module/audio.css

In order to install it, past the followed command or clone the repo & run the python script:
`cd ~
git clone https://github.com/SamuelPinaLopes/hyprland-dotfiles.git
cd hyprland-dotfiles
python install.py`

## Features

Key functionalities consider important for this repository:
- **Keybinds:** 90% of environment have a keybind;
- **Submaps:** Adds a keybind to toggle a new environment of keybinds;
- **Waybar Auto Hide:** Autohides waybar when cursor is far way;
- **Idle:** Auto PC Uptime Management;
- **Battery Charge Limit:** Auto sets a battery limit on boot;

### UpComing Features

Another aspects convered by this repository consider important but in development or not ready to use:
- **Custom AutoHide Waybar Script:** A specific script to hide waybar with some specific features such as: *custom animation*, *timing to hide and unhide*, *buttom to toggle AutoHide* and *unhide waybar on activities* (volume, brightness, power profile, etc).
- **Show Mounted Flashdrives**;
- **Show Connected Game Devices**;
- **Smooth Dim Screen:** easy in & out on brightness change;
- **Audio Equalizer**;
- **Monkeytype & 10fastfingers Integration**;
- **Confirmation Dialog:** Ask to confirm something before some actions that kills the compositor (*reboot*, *shutdown*, etc);
- **Smooth Audio Velocity Change**;

## Programs Configuration Files

*Currently not available but will be soon.*

## Issues

I'm open to *fix issues* and problems that may happen because of wrong syntax or missmatch configs.
If you find an issue let me know in *issues github panel*. Discribe exactly what you did and what happend, if possible send a few screenshots would help.

## Disclaimer

Please **do not send pull requests**, this repository is *intend* to be *only my own custom hyprland setup*, free and available for other people use.

*A file links was used throughout this repository! Take a look over that*

This hyprland dotfile is specially made for laptops, some settings may not be available on desktop.

These configurations are tailored to my personal setup and preferences. You may need to adjust paths, dependencies, keybindings, or other settings to make them work on your system.

## License

This repository is licensed under the MIT License. See LICENSE for more information.
