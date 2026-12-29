# dotfiles

Personal configuration files for my Sway setup on Ubuntu, managed with [GNU Stow](https://www.gnu.org/software/stow/).

<!-- Add screenshots/desktop.png and uncomment the next line -->
<!-- ![desktop](screenshots/desktop.png) -->

## Setup

| | |
|---|---|
| **OS** | Ubuntu 26.04 |
| **WM** | Sway (Wayland) |
| **Bar** | Waybar |
| **Terminal** | foot |
| **Launcher** | fuzzel |
| **Notifications** | mako |
| **File manager** | Nautilus |
| **Shell** | bash |
| **Fonts** | Inter, JetBrains Mono |
| **Hardware** | Alienware m16 R1 (Intel + NVIDIA) |

Menus and comments are in Spanish.

## Structure

Each folder is a Stow package. Inside it, files are laid out exactly as they would be in `$HOME`, so Stow knows where to create the symlinks.

```
~/.dotfiles/
├── bash/        → ~/.bashrc, ~/.profile, ~/.inputrc
├── btop/        → ~/.config/btop/
├── fastfetch/   → ~/.config/fastfetch/
├── foot/        → ~/.config/foot/
├── fuzzel/      → ~/.config/fuzzel/
├── gtk/         → ~/.config/gtk-3.0/, ~/.config/gtk-4.0/, ~/.gtkrc-2.0
├── mako/        → ~/.config/mako/
├── scripts/     → ~/.local/bin/wifi-menu, ~/.local/bin/bt-menu
├── sway/        → ~/.config/sway/
├── waybar/      → ~/.config/waybar/
├── wallpaper/   (not a Stow package, Sway reads it from here)
├── requirements.txt
└── README.md
```

## Installation

### Step 1: Install Git

```bash
sudo apt update
sudo apt install -y git
```

### Step 2: Clone the repository

Clone it into `~/.dotfiles`. The location matters: Stow uses the parent folder (`~`) as the target, and Sway loads the wallpaper from `~/.dotfiles/wallpaper/`.

```bash
git clone https://github.com/Jesus17632/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### Step 3: Install dependencies

`requirements.txt` lists the packages these configs need. Comment lines (`#`) are filtered out before passing the list to apt.

```bash
sudo apt install -y $(grep -v '^#' requirements.txt)
```

> If a package is not available on your version (for example `cliphist` on older releases), remove it from the list and run the command again.

The GTK theme (Orchis-Yellow-Dark), icons (kora-yellow) and cursor (Future-cursors) are not in the Ubuntu repositories and must be installed separately. Without them, the system defaults are used.

### Step 4: Back up existing configs

Stow does not overwrite existing files. If a config already exists (Ubuntu ships a default `~/.bashrc`, for example), it reports a conflict and stops. Move those files to a backup folder first:

```bash
mkdir -p ~/dotfiles-backup
mv ~/.bashrc ~/.profile ~/.inputrc ~/.gtkrc-2.0 ~/dotfiles-backup/ 2>/dev/null
for d in btop fastfetch foot fuzzel gtk-3.0 gtk-4.0 mako sway waybar; do
  mv ~/.config/$d ~/dotfiles-backup/ 2>/dev/null
done
```

### Step 5: Preview the symlinks

`-n` performs no changes and `-v` shows what would happen.

```bash
stow -nv --no-folding bash btop fastfetch foot fuzzel gtk mako scripts sway waybar
```

### Step 6: Create the symlinks

If there are no conflicts:

```bash
stow --no-folding bash btop fastfetch foot fuzzel gtk mako scripts sway waybar
```

`--no-folding` links individual files instead of whole folders, so other programs do not write inside the repository.

### Step 7: Adjust it to your hardware

- **Display:** `sway/.config/sway/config` sets a scale of 1.5 for `eDP-1`. List your outputs with `swaymsg -t get_outputs`.
- **Keyboard:** the layout is `us` with the `altgr-intl` variant.
- **GPU:** `~/.profile` starts Sway with `--unsupported-gpu`, which is needed with the proprietary NVIDIA driver. The GPU module in Waybar also expects NVIDIA.

### Step 8: Start Sway

Log out and log in on the first TTY (`tty1`). `~/.profile` starts Sway automatically.

## Keybindings

`Super` is the Windows key.

| Keys | Action |
|---|---|
| `Super + Enter` | Terminal |
| `Super + D` | App launcher |
| `Super + Shift + F` | File manager |
| `Super + I` | Wi-Fi menu |
| `Super + B` | Bluetooth menu |
| `Super + Shift + V` | Audio output menu |
| `Super + C` | Clipboard history |
| `Super + Shift + S` | Screenshot of an area, to clipboard |
| `Print` | Full screenshot, to clipboard |
| `Super + Shift + Q` | Close window |
| `Super + F` | Fullscreen |
| `Super + Shift + Space` | Toggle floating |
| `Super + arrows` or `H J K L` | Move focus |
| `Super + Shift + arrows` or `H J K L` | Move window |
| `Super + 1…0` | Go to workspace |
| `Super + Shift + 1…0` | Move window to workspace |
| `Super + R` | Resize mode (`Esc` to exit) |
| `Super + T` | Toggle touchpad |
| `Super + Escape` | Lock screen |
| `Super + Shift + C` | Reload Sway |
| `Super + Shift + E` | Exit Sway |

## Usage

### Update the configs on this machine

Every config is a symlink, so editing `~/.config/sway/config` edits the file inside the repository. Commit and push as usual:

```bash
cd ~/.dotfiles
git status
git add -A
git commit -m "Describe the change"
git push
```

### Sync changes on another machine

```bash
cd ~/.dotfiles
git pull
stow --no-folding bash btop fastfetch foot fuzzel gtk mako scripts sway waybar
```

Running Stow again links any new files.

### Remove a package

Deletes the symlinks without touching the files in the repository:

```bash
stow -D <package>
```

## Notes

- On Ubuntu and Debian, `bat` is installed as `batcat`. Aliases in `.bashrc` map both `bat` and `cat` to it.
- Personal aliases and paths go in `~/.bash_aliases`, which `.bashrc` loads and is not part of this repository.
- Wi-Fi passwords, SSH keys and tokens are never stored in this repository.
