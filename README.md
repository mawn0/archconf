# THIS ARCH CONFIG IS A COMBINATION OF NOUGHT, AI AND SOME ATTEMPTS OF ME HALF ASLEEP AT 4AM.
# DONT JUDGE ME!






# archconf

My Arch Linux desktop setup: Hyprland + the **Nothing** shell/config, plus the
dotfiles and package lists needed to put it on a fresh Arch machine.

The repo is laid out as a live `~/.config` directory, so cloning it into
`~/.config` (or copying its contents there) gives you the configs directly.
`./install` then installs the packages and the few assets that live outside
`~/.config`.

## What is here

| Path | What it is |
| --- | --- |
| `hypr/` | Hyprland, Hyprlock, Hypridle configs and wallpapers |
| `quickshell/nothing/` | The Nothing desktop shell (bar, launcher, lock, settings) |
| `nothing/` | Shell state/config (`config.json`, cava, idle) |
| `scripts/` | Helper scripts, theme appliers and the SDDM session installer |
| `theme/` | GTK/KDE/Spicetify/Vesktop/Zen theme sources |
| `kitty/`, `fish/`, `fastfetch/`, `cava/`, `mpv/`, `fontconfig/` | App configs |
| `gtk-3.0/`, `gtk-4.0/`, `kdeglobals`, `darklyrc`, `dolphinrc` | Look & feel |
| `dconf/archconf.ini` | Portable text dump of the GTK/portal dconf settings |
| `packages/` | Explicit pacman + AUR package lists from this machine |
| `home/` | Optional home dotfiles and the lock-screen wallpaper |
| `local-share/` | Launcher entries, Dolphin action and icon installed by the rice |
| `install` | Bootstrap script (packages, assets, themes, SDDM session) |

## Fresh Arch install

1. Boot a fresh Arch install and log in as your normal user (the same username
   is easiest; a few paths contain `/home/mawn`).
2. Make sure `git`, `base-devel` and `sudo` work.
3. Put the repo at `~/.config`. On a brand-new account `~/.config` may already
   exist from skel files, so move it aside first:

   ```bash
   mv ~/.config ~/.config.before-archconf
   git clone https://github.com/mawn0/archconf.git ~/.config
   cd ~/.config
   ```

   If you already downloaded/copied the repo somewhere else, this also works:

   ```bash
   rsync -a /path/to/archconf/ ~/.config/
   ```

4. Run the bootstrap:

   ```bash
   ./install              # packages + home dotfiles + launchers + icon theme + dconf
   ./install --session    # optional: SDDM "Nothing" session + greeter theme
   ./install --theme      # optional: apply GTK/KDE/Spicetify/Vesktop/Zen themes
   ```

   Useful flags:

   ```text
   --all           packages + files + themes + session
   --packages      official packages and AUR packages only
   --files         home dotfiles, launchers/assets and icon theme only
   --deps          run scripts/install-deps.sh (curated rice dependencies)
   --upgrade       full pacman -Syu before installing
   --force-home    replace existing files in $HOME (they are backed up first)
   --yes           assume "yes" for prompts
   ```

5. Log out/in (or reboot) so Hyprland, the shell and SDDM pick everything up.

## Notes and gotchas

- **Package list is a snapshot.** `packages/pacman-explicit.txt` is
  `pacman -Qqen` from this machine. It includes kernel/GPU packages such as
  `linux`, `amd-ucode`, Intel media packages and several `xf86-video-*`
  drivers. Review it if the target machine has different hardware; the
  installer skips names that are not in the target's sync DB but cannot know
  which drivers you actually want.
- **AUR helper.** The installer uses `yay` or `paru` and offers to build `yay`
  if neither exists.
- **Home dotfiles are optional.** `home/` contains `.bashrc`, `.bash_profile`,
  `.gitconfig` and `Pictures/wallpapers/wallpapers.jpg`. Existing files are
  left alone unless you pass `--force-home`.
- **Some paths are user-specific.** Hyprlock points at
  `~/Pictures/wallpapers/wallpapers.jpg`, and Spicetify's `prefs_path` is a
  `/home/mawn/...` path. Using the username `mawn` avoids edits; otherwise
  adjust those files after cloning.
- **The greeter theme is fetched by the session script** from
  `sddm-astronaut-theme` at a pinned commit; it is not vendored here.

## Deliberately not tracked

The `.gitignore` is deny-by-default. These are not in the repo on purpose:

- browser profiles (`mozilla/`), VSCodium caches, Unity/Cemu/WiiU app data
- `opencode/service.json` (contains a service password)
- `nothing/mind.env`, `pulse/cookie`, KDE Connect keys
- `dconf/user`, `fish/fish_variables`, session/telemetry/cache files
  (the portable dconf dump lives at `dconf/archconf.ini` instead)
- every `*.bak-*` backup created by the rice installers

If you need one of these on a new machine, copy it by hand; do not commit it.

## Updating the repo

```bash
cd ~/.config
git add -A
git commit -m "update config"
git push
```

The repo is private, so the new machine needs access to
`https://github.com/mawn0/archconf.git`.
