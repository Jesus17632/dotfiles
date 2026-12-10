# dotfiles

Personal configuration files for my Sway setup on Linux, managed with [GNU Stow](https://www.gnu.org/software/stow/).

![desktop](screenshots/desktop.png)

## Setup

| | |
|---|---|
| **OS** | Ubuntu |
| **WM** | Sway (Wayland) |
| **Bar** | Waybar |
| **Terminal** | foot |
| **Launcher** | fuzzel |
| **Notifications** | mako |
| **Shell** | bash |
| **Editor** | Neovim |
| **Font** | JetBrains Mono |

## Structure

Each folder is a Stow package. Inside it, files are laid out exactly as they would be in `$HOME`, so Stow knows where to create the symlinks.

```
~/.dotfiles/
├── sway/        → ~/.config/sway/
├── waybar/      → ~/.config/waybar/
├── foot/        → ~/.config/foot/
├── fuzzel/      → ~/.config/fuzzel/
├── mako/        → ~/.config/mako/
├── swaylock/    → ~/.config/swaylock/
├── kanshi/      → ~/.config/kanshi/
├── nvim/        → ~/.config/nvim/
├── btop/        → ~/.config/btop/
├── bat/         → ~/.config/bat/
├── mpv/         → ~/.config/mpv/
├── imv/         → ~/.config/imv/
├── gtk/         → ~/.config/gtk-3.0/, ~/.config/gtk-4.0/, ~/.gtkrc-2.0
├── bash/        → ~/.bashrc, ~/.profile, ~/.inputrc
├── requirements.txt
└── README.md
```

## Installation

### Step 1: Install Git

Git is needed to clone the repository. On a fresh system it may not be installed yet.

```bash
sudo apt update
sudo apt install -y git
```

### Step 2: Clone the repository

The repository is cloned into `~/.dotfiles`. Stow uses the parent folder (`~`) as the target, so the location matters.

```bash
git clone https://github.com/Jesus17632/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### Step 3: Install dependencies

`requirements.txt` lists every package these configs need. Comment lines (`#`) are filtered out before passing the list to apt.

```bash
sudo apt install -y $(grep -v '^#' requirements.txt)
```

> If a package is not available on your distribution or version (for example `cliphist` on older releases), remove it from the list and run the command again.

### Step 4: Back up existing configs

Stow will not overwrite existing files. If a config already exists (Ubuntu ships a default `~/.bashrc`, for example), Stow reports a conflict and stops. Move those files to a backup folder first:

```bash
mkdir -p ~/dotfiles-backup
mv ~/.bashrc ~/.profile ~/.inputrc ~/dotfiles-backup/ 2>/dev/null
mv ~/.config/sway ~/.config/waybar ~/.config/foot ~/dotfiles-backup/ 2>/dev/null
```

Adjust the list to the packages you plan to install. Missing files are ignored silently.

### Step 5: Preview the symlinks

Run Stow in simulation mode first. `-n` performs no changes and `-v` shows what would happen.

```bash
stow -nv */
```

If there are no conflicts, continue to the next step.

### Step 6: Create the symlinks

Install every package:

```bash
stow */
```

Or only the ones you need. For example, on a server without a desktop:

```bash
stow bash nvim btop
```

### Step 7: Start Sway

Log out and select **Sway** from your display manager, or start it from a TTY:

```bash
sway
```

## Quick install

All steps in one block, for a fresh machine:

```bash
sudo apt update && sudo apt install -y git
git clone https://github.com/Jesus17632/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
sudo apt install -y $(grep -v '^#' requirements.txt)
mkdir -p ~/dotfiles-backup
mv ~/.bashrc ~/.profile ~/.inputrc ~/dotfiles-backup/ 2>/dev/null
stow */
```

## Usage

### Update the configs on this machine

Because every config is a symlink, editing `~/.config/sway/config` edits the file inside the repository. Commit and push as usual:

```bash
cd ~/.dotfiles
git status
git add .
git commit -m "Describe the change"
git push
```

### Sync changes on another machine

```bash
cd ~/.dotfiles
git pull
```

The symlinks already point to the updated files, so no extra step is needed.

### Add a new config

```bash
cd ~/.dotfiles
mkdir -p <program>/.config
mv ~/.config/<program> <program>/.config/
stow <program>
```

### Remove a package

Deletes the symlinks without touching the files in the repository:

```bash
stow -D <package>
```

## Notes

- On Ubuntu and Debian, `bat` is installed as `batcat`. An alias in `.bashrc` maps it back to `bat`.
- Credentials, SSH keys and tokens are never stored in this repository.