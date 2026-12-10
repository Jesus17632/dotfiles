# dotfiles

Personal configuration files for my Linux setup, managed with [GNU Stow](https://www.gnu.org/software/stow/).

![desktop](screenshots/desktop.png)

## Setup

| | |
|---|---|
| **WM** | Sway (Wayland) |
| **OS** | Ubuntu |
| **Bar** | Waybar |
| **Terminal** | foot |
| **Launcher** | wofi |
| **Shell** | bash |

## Structure

Each folder is a Stow package that mirrors the layout of `$HOME`:

```
.dotfiles/
├── sway/      → ~/.config/sway
├── waybar/    → ~/.config/waybar
├── foot/      → ~/.config/foot
├── bash/      → ~/.bashrc, ~/.profile, ~/.inputrc
└── git/       → ~/.gitconfig
```

## Installation

```bash
sudo apt install stow git
git clone https://github.com/Jesus17632/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

Install everything:
```bash
stow */
```

Or only specific packages, for example on a server without a desktop:
```bash
stow bash git
```

To remove a package's symlinks:
```bash
stow -D sway
```

## Notes

- Existing config files must be moved or removed before stowing, otherwise Stow will report a conflict.
- Use `stow -nv <package>` to preview changes without applying them.