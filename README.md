# minimal-hyprland-btw

A more cleaned up version of Hyprland (make sure to change monitor res and refresh rate if necessary)

## Contents

| Path | Destination |
| --- | --- |
| `hypr/hyprland.lua` | `~/.config/hypr/hyprland.lua` |
| `foot/` | `~/.config/foot/` |
| `nvim/` | `~/.config/nvim/` |
| `waybar/` | `~/.config/waybar/` |
| `wofi/` | `~/.config/wofi/` |
| `walls/` | `~/walls/` |

## Install

```sh
git clone https://github.com/dariobtw/minimal-hyprland-btw.git
cd minimal-hyprland-btw

# Back up your existing configs first, then copy/symlink the ones you want:
cp -r nvim/. ~/.config/nvim/
cp -r foot/. ~/.config/foot/
cp -r waybar/. ~/.config/waybar/
cp -r wofi/. ~/.config/wofi/
cp -r walls/. ~/walls/
```

The Hyprland config is written in Lua (`hyprland.lua`) and requires a Lua config loader for Hyprland (e.g. [hyprlua](https://github.com/hyprland-community/hyprlua)).

Neovim plugins are managed by [lazy.nvim](https://github.com/folke/lazy.nvim) and will bootstrap on first launch.

# NOTE: This is NOT my main Nvim config and i only use this config on spare machines. Use it wherever you want
