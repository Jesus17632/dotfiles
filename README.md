<div align="center">

# dotfiles

**A dark red Sway desktop for Ubuntu, managed with GNU Stow**

![Ubuntu](https://img.shields.io/badge/Ubuntu-26.04-C4222C?style=flat-square&labelColor=081017)
![Sway](https://img.shields.io/badge/WM-Sway-C4222C?style=flat-square&labelColor=081017)
![Shell](https://img.shields.io/badge/Shell-bash-C4222C?style=flat-square&labelColor=081017)
![Stow](https://img.shields.io/badge/Managed%20with-Stow-C4222C?style=flat-square&labelColor=081017)

<img src="screenshots/launcher.png" alt="Desktop with the app launcher open" width="100%">

[Features](#features) ·
[What gets installed](#what-gets-installed) ·
[Quick install](#quick-install) ·
[Update](#update) ·
[Keybindings](#keybindings) ·
[Customize](#customize) ·
[Troubleshooting](#troubleshooting)

</div>

## Screenshots

| Wi-Fi menu | Bluetooth menu |
|:---:|:---:|
| <img src="screenshots/wifi.png" alt="Wi-Fi menu" width="400"> | <img src="screenshots/bluetooth.png" alt="Bluetooth menu" width="400"> |

## Memory usage

About **1.3 GiB of RAM** right after boot, with Sway, Waybar and one terminal open.

<img src="screenshots/terminal.png" alt="fastfetch showing memory usage after boot" width="700">

> Measured on an Alienware m16 R1 with the NVIDIA driver loaded. Your numbers will vary.

## Features

- **Consistent look:** one dark palette with red accents across the bar, menus, terminal and notifications.
- **Wi-Fi menu:** connect, scan, join hidden networks and forget saved ones, without leaving the keyboard.
- **Bluetooth menu:** pair and connect in a single step, with battery level when the device reports it.
- **Audio, clipboard and app menus:** all of them use fuzzel, so they look and work the same way.
- **System info in the bar:** CPU, RAM, GPU, temperature, brightness, volume and battery.
- **Easy to undo:** every config is a symlink, so removing it leaves your system clean.

> The menus and the comments in the configs are in Spanish.

## What gets installed

The packages below come from the Ubuntu repositories and are listed in [`requirements.txt`](requirements.txt).

| Category | Packages | What for |
|---|---|---|
| **Desktop** | `sway` `swaybg` `swayidle` `swaylock` `xwayland` `x11-xserver-utils` `libglib2.0-bin` | Window manager, wallpaper, idle and lock screen, support for X11 apps, theme settings |
| **Bar and menus** | `waybar` `fuzzel` | Top bar, app launcher and menus |
| **Notifications** | `mako-notifier` `libnotify-bin` | Show and send notifications |
| **Terminal** | `foot` `neovim` `btop` `nvtop` `fastfetch` `bat` `fzf` | Terminal, editor, system and GPU monitors, system info, file viewer, fuzzy search |
| **Files and media** | `nautilus` `mpv` `imv` | File manager, video player, image viewer |
| **Network and Bluetooth** | `network-manager` `bluez` `libspa-0.2-bluetooth` `rfkill` | Wi-Fi, Bluetooth and Bluetooth audio |
| **Audio** | `pipewire` `pipewire-pulse` `wireplumber` `pavucontrol` `playerctl` `pulseaudio-utils` | Sound, volume control and media keys |
| **Screenshots and clipboard** | `grim` `slurp` `wl-clipboard` `cliphist` | Capture the screen, copy, and clipboard history |
| **System integration** | `brightnessctl` `brightness-udev` `lxpolkit` `xdg-desktop-portal-wlr` `xdg-desktop-portal-gtk` `qt6-wayland` | Brightness keys, password prompts, screen sharing, Qt apps |
| **Fonts** | `fonts-inter` `fonts-jetbrains-mono` `fonts-noto-core` `fonts-noto-color-emoji` | Interface, notifications and emoji |
| **Dotfiles** | `git` `stow` | Download the repository and create the symlinks |

### Theme, icons and cursor

These are not in the Ubuntu repositories, so a copy is included in [`assets/`](assets). The installation copies them to `~/.local/share/`, and Sway turns them on when it starts. See [Credits](#credits) for the authors.

| | Name | Original project |
|---|---|---|
| **GTK theme** | Orchis-Yellow-Dark | [vinceliuice/Orchis-theme](https://github.com/vinceliuice/Orchis-theme) |
| **Icons** | kora-yellow | [bikass/kora](https://github.com/bikass/kora) |
| **Cursor** | Future-cursors | [yeyushengfan258/Future-cursors](https://github.com/yeyushengfan258/Future-cursors) |

## Quick install

For a fresh Ubuntu system. It moves your current configs to `~/dotfiles-backup` before linking the new ones.

```bash
sudo apt update && sudo apt install -y git
git clone https://github.com/Jesus17632/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
sudo apt install -y $(grep -v '^#' requirements.txt)

# Allow your user to change the screen brightness
sudo usermod -aG video $USER

# Back up your current configs
mkdir -p ~/dotfiles-backup
mv ~/.bashrc ~/.profile ~/.inputrc ~/.gtkrc-2.0 ~/dotfiles-backup/ 2>/dev/null
for d in btop fastfetch foot fuzzel gtk-3.0 gtk-4.0 mako sway waybar; do
  mv ~/.config/$d ~/dotfiles-backup/ 2>/dev/null
done

# Install the theme, icons and cursor
mkdir -p ~/.local/share
cp -a assets/. ~/.local/share/

# Link the configs
stow --no-folding bash btop fastfetch foot fuzzel gtk mako scripts sway waybar
```

Then restart, so the brightness permission takes effect:

```bash
sudo reboot
```

Log in on the first text console (`tty1`). Sway starts automatically.

> [!TIP]
> Before starting Sway, check [Customize](#customize) to set your display scale and keyboard layout.

> [!NOTE]
> On Ubuntu Server, Wi-Fi may need one extra step. See [Troubleshooting](#troubleshooting).

If you prefer to understand each command, follow the [step-by-step installation](#step-by-step-installation).

## Update

Already installed? Run all of these commands. `git pull` only downloads the changes, the rest installs them:

```bash
cd ~/.dotfiles
git pull
sudo apt install -y $(grep -v '^#' requirements.txt)
mkdir -p ~/.local/share
cp -a assets/. ~/.local/share/
stow --no-folding bash btop fastfetch foot fuzzel gtk mako scripts sway waybar
swaymsg reload
```

If `git pull` complains about local changes, save them first with `git stash`, pull again, and restore them with `git stash pop`.

If the icons, theme or cursor do not change, log out and log in again. Still not working? See [Troubleshooting](#troubleshooting).

## Keybindings

`Super` is the Windows key.

### Apps and menus

| Keys | Action |
|---|---|
| `Super` + `Enter` | Terminal |
| `Super` + `D` | App launcher |
| `Super` + `Shift` + `F` | File manager |
| `Super` + `I` | Wi-Fi menu |
| `Super` + `B` | Bluetooth menu |
| `Super` + `Shift` + `V` | Audio output menu |
| `Super` + `C` | Clipboard history |

### Windows and workspaces

| Keys | Action |
|---|---|
| `Super` + `Shift` + `Q` | Close window |
| `Super` + `F` | Fullscreen |
| `Super` + `Shift` + `Space` | Toggle floating |
| `Super` + arrows, or `H` `J` `K` `L` | Move focus |
| `Super` + `Shift` + arrows, or `H` `J` `K` `L` | Move window |
| `Super` + `R` | Resize mode, `Esc` to exit |
| `Super` + `1` to `0` | Go to workspace |
| `Super` + `Shift` + `1` to `0` | Move window to workspace |

### System

| Keys | Action |
|---|---|
| `Print` | Full screenshot, to the clipboard |
| `Super` + `Shift` + `S` | Screenshot of an area, to the clipboard |
| `Super` + `T` | Toggle touchpad |
| `Super` + `Escape` | Lock screen |
| `Super` + `Shift` + `C` | Reload Sway |
| `Super` + `Shift` + `E` | Exit Sway |

## Customize

Unless noted, these settings are in `~/.config/sway/config`. Press `Super` + `Shift` + `C` to apply the changes.

### Display scale

The default is `1.5`, meant for a 16-inch 2560x1600 laptop screen. If everything looks too big, lower it:

```
output eDP-1 scale 1
```

`1` suits most 1080p screens, and `1.25` is a middle ground. `eDP-1` is usually the built-in laptop screen. To see the names of yours:

```bash
swaymsg -t get_outputs
```

### Wallpaper

Replace `~/.dotfiles/wallpaper/wallpaper.jpg` with your own image, or change the path:

```
output * bg ~/Pictures/my-wallpaper.jpg fill
```

### Theme, icons and cursor

Look for the `Tema, iconos y cursor` block at the end of the file. For example, to use other icons:

```
gsettings set org.gnome.desktop.interface icon-theme 'Adwaita'
```

For the cursor, also change the `seat seat0 xcursor_theme` line. The icons in the app launcher are set by `icon-theme` in `~/.config/fuzzel/fuzzel.ini`.

### Keyboard layout

The default is US English with accents on the right `Alt` key. Look for the `input type:keyboard` block:

| Layout | Settings |
|---|---|
| US English with accents (default) | `xkb_layout us` and `xkb_variant altgr-intl` |
| US English | `xkb_layout us` |
| Spanish (Spain) | `xkb_layout es` |
| Spanish (Latin America) | `xkb_layout latam` |

Remove the `xkb_variant` line when you use a layout that does not list one. To use two layouts and switch between them with `Alt` + `Shift`:

```
input type:keyboard {
    xkb_layout us,latam
    xkb_options grp:alt_shift_toggle
}
```

### GPU

Sway starts from `~/.profile` with the `--unsupported-gpu` option:

| Your GPU | What to do |
|---|---|
| **NVIDIA**, proprietary driver | Leave it as it is. Sway refuses to start without this option |
| **Intel or AMD** | Nothing. The option has no effect |

Two more details:

- `WLR_NO_HARDWARE_CURSORS=1`, also in `~/.profile`, avoids cursor problems on NVIDIA. You can delete that line on Intel or AMD.
- In Waybar, the GPU module only reads NVIDIA cards and shows `off` on the rest. The temperature module reads Intel CPUs. Remove them from `modules-left` in `~/.config/waybar/config` if you do not need them.

## Troubleshooting

**The theme, icons or cursor are not applied**

1. Check that the files are there. You should see `kora-yellow`, `Future-cursors` and `Orchis-Yellow-Dark`:

   ```bash
   ls ~/.local/share/icons ~/.local/share/themes
   ```

2. If they are missing, copy them:

   ```bash
   mkdir -p ~/.local/share && cp -a ~/.dotfiles/assets/. ~/.local/share/
   ```

3. Reload Sway with `Super` + `Shift` + `C`, then close and reopen your apps.

**The brightness keys do not work**

1. Check that `video` appears in your groups:

   ```bash
   groups
   ```

2. If it is missing, add your user and restart:

   ```bash
   sudo usermod -aG video $USER
   sudo reboot
   ```

3. If it is there, check that `brightness-udev` is installed, then restart:

   ```bash
   sudo apt install brightness-udev
   sudo reboot
   ```

**The Wi-Fi menu shows no networks (Ubuntu Server)**

The menu needs NetworkManager, but Ubuntu Server uses `systemd-networkd` by default.

1. Check who manages your Wi-Fi card:

   ```bash
   nmcli device status
   ```

2. If it shows as `unmanaged`, switch to NetworkManager. Your saved network is kept. **Do not do this over SSH:** if something fails, you could lose access to the machine.

   ```bash
   printf 'network:\n  version: 2\n  renderer: NetworkManager\n' | sudo tee /etc/netplan/90-networkmanager.yaml
   sudo chmod 600 /etc/netplan/90-networkmanager.yaml
   sudo netplan generate
   ```

3. If `netplan generate` shows no errors, restart:

   ```bash
   sudo reboot
   ```

To undo it, delete that file and restart.

**Stow reports a conflict**

A normal file already exists where the symlink should go. Move it to `~/dotfiles-backup` and run the `stow` command again.

**Everything looks too big or too small**

Change the [display scale](#display-scale).

## More details

### Step-by-step installation

<details>
<summary><b>Show the steps</b></summary>

<br>

**1. Install Git**, needed to download the repository.

```bash
sudo apt update
```

```bash
sudo apt install -y git
```

**2. Clone the repository** into `~/.dotfiles`. Keep this exact location: Stow links into the parent folder (`~`), and Sway loads the wallpaper from here.

```bash
git clone https://github.com/Jesus17632/dotfiles.git ~/.dotfiles
```

```bash
cd ~/.dotfiles
```

**3. Install the packages.** `grep` skips the comment lines and passes the rest to apt.

```bash
sudo apt install -y $(grep -v '^#' requirements.txt)
```

If apt cannot find a package, remove it from `requirements.txt` and run the command again.

**4. Allow your user to change the screen brightness.** The brightness keys need your user in the `video` group. `-a` adds you without removing your other groups.

```bash
sudo usermod -aG video $USER
```

**5. Back up your current configs.** Stow never overwrites files. If one already exists, it reports a conflict and stops.

```bash
mkdir -p ~/dotfiles-backup
```

```bash
mv ~/.bashrc ~/.profile ~/.inputrc ~/.gtkrc-2.0 ~/dotfiles-backup/ 2>/dev/null
```

```bash
for d in btop fastfetch foot fuzzel gtk-3.0 gtk-4.0 mako sway waybar; do mv ~/.config/$d ~/dotfiles-backup/ 2>/dev/null; done
```

**6. Install the theme, icons and cursor.** They are copied instead of linked, because Flatpak apps may not be able to follow links into this repository. Sway turns them on when it starts.

```bash
mkdir -p ~/.local/share
```

```bash
cp -a assets/. ~/.local/share/
```

**7. Preview the symlinks.** `-n` changes nothing and `-v` shows what would happen.

```bash
stow -nv --no-folding bash btop fastfetch foot fuzzel gtk mako scripts sway waybar
```

**8. Create the symlinks**, if there were no conflicts.

```bash
stow --no-folding bash btop fastfetch foot fuzzel gtk mako scripts sway waybar
```

**9. Start Sway.** Restart, so the brightness permission takes effect, and log in on `tty1`. If your system boots into a graphical login, press `Ctrl` + `Alt` + `F3`, log in and run:

```bash
sway --unsupported-gpu
```

</details>

### How Stow works

<details>
<summary><b>Show the explanation</b></summary>

<br>

Each folder in this repository is a *package*. Inside it, the files follow the same structure as your home folder. Stow creates a symlink for each one:

```
~/.config/sway/config  →  ~/.dotfiles/sway/.config/sway/config
```

The program reads its usual path, but the real file lives in the repository. Editing one edits the other.

Install a single package:

```bash
stow --no-folding foot
```

Remove a package. This deletes the symlinks and keeps the files in the repository:

```bash
stow -D foot
```

Add your own config, for example Neovim:

```bash
mkdir -p nvim/.config
```

```bash
mv ~/.config/nvim nvim/.config/
```

```bash
stow --no-folding nvim
```

Run these commands from `~/.dotfiles`. The `--no-folding` option links individual files instead of whole folders, so other programs do not write inside the repository.

</details>

### Repository structure

<details>
<summary><b>Show the structure</b></summary>

<br>

```
~/.dotfiles/
├── bash/          → ~/.bashrc, ~/.profile, ~/.inputrc
├── btop/          → ~/.config/btop/
├── fastfetch/     → ~/.config/fastfetch/
├── foot/          → ~/.config/foot/
├── fuzzel/        → ~/.config/fuzzel/
├── gtk/           → ~/.config/gtk-3.0/, ~/.config/gtk-4.0/, ~/.gtkrc-2.0
├── mako/          → ~/.config/mako/
├── scripts/       → ~/.local/bin/wifi-menu, ~/.local/bin/bt-menu
├── sway/          → ~/.config/sway/
├── waybar/        → ~/.config/waybar/
├── assets/          theme, icons and cursor, copied to ~/.local/share/
├── screenshots/     images for this README
├── wallpaper/       read directly by Sway
├── LICENSES/        license of the bundled themes
├── LICENSE          license of the configs and scripts
├── requirements.txt
└── README.md
```

`assets/`, `screenshots/`, `LICENSES/` and `wallpaper/` are not Stow packages, so they are not in the `stow` commands.

</details>

### Uninstall

<details>
<summary><b>Show the steps</b></summary>

<br>

Remove all the symlinks:

```bash
cd ~/.dotfiles && stow -D bash btop fastfetch foot fuzzel gtk mako scripts sway waybar
```

Remove the theme, icons and cursor:

```bash
rm -r ~/.local/share/icons/kora-yellow ~/.local/share/icons/Future-cursors ~/.local/share/themes/Orchis-Yellow-Dark
```

Then move your old files back from `~/dotfiles-backup`. The installed packages stay on your system.

</details>

## Notes

- `bat` is called `batcat` on Ubuntu. Aliases in `.bashrc` map both `bat` and `cat` to it.
- Put your personal aliases in `~/.bash_aliases`. `.bashrc` loads it and it is not part of this repository.
- Wi-Fi passwords, SSH keys and tokens are never stored here.

## Credits

The theme, icons and cursor in `assets/` belong to their authors and are distributed under the [GPL-3.0](LICENSES/GPL-3.0.txt) license:

- [Orchis](https://github.com/vinceliuice/Orchis-theme) by vinceliuice
- [kora](https://github.com/bikass/kora) by bikass
- [Future-cursors](https://github.com/yeyushengfan258/Future-cursors) by yeyushengfan258

## License

My configs and scripts are released under the [GPL-3.0](LICENSE) license: you can use, modify and share them, as long as you keep them under the same license and give credit.
