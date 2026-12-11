# Third-party notices

This repository is a personal Arch/Hyprland rice. It is a **collection** of
works under different licenses, not a single-licensed codebase. The MIT grant
in `LICENSE` applies only to original configuration and scripts authored for
this repository. The components below keep their own licenses and are **not**
covered by that MIT grant.

If you reuse this repository, check each component and keep its notice. If you
are the rights holder of something here and want it removed or credited
differently, open an issue.

## Code and configuration

| Path | Origin | License |
| --- | --- | --- |
| `kitty/search.py` | [trygveaa/kitty-kitten-search](https://github.com/trygveaa/kitty-kitten-search) | GPL-3.0 |
| `theme/vesktop/nothing.theme.css` | Built on [refact0r/system24](https://github.com/refact0r/system24) and [refact0r/midnight-discord](https://github.com/refact0r/midnight-discord); theme adaptation by [0xbbuddha](https://github.com/0xbbuddha/dotfiles_nothing_os) | MIT (refact0r), see file header |
| `spicetify/CustomApps/marketplace/` | [spicetify/marketplace](https://github.com/spicetify/marketplace) | MIT |
| `cava/shaders/orion_*.frag` | rezky_nightky | MIT (SPDX headers in each file) |
| `cava/shaders/eye_of_phi.frag` | Shadertoy, user ChunderFPV (see file header) | Not specified upstream |
| `cava/shaders/bar_spectrum.frag`, `northern_lights.frag`, `spectrogram.frag`, `winamp_line_style_spectrum.frag`, `pass_through.vert` | No license header; likely from cava or Shadertoy | Verify before redistribution |
| `hypr/` | Adapted from [end-4/dots-hyprland](https://github.com/end-4/dots-hyprland) (illogical-impulse), [OmarKrypton/dotfiles](https://github.com/OmarKrypton/dotfiles) and a Hyprlock config by [SherLock707](https://github.com/SherLock707) | GPL-3.0 for end-4 portions; others have no detected license |
| `theme/` (GTK, KDE, Spicetify, Zen, icons) | Original adaptation for this rice, with Nothing OS as visual reference | MIT for original portions; Nothing marks belong to their owner |

The GPL-3.0 text is available at <https://www.gnu.org/licenses/gpl-3.0.txt>.

## Artwork and wallpapers

These files are **not** licensed by this repository. Their provenance is not
fully documented, and several appear to depict third-party characters or
artwork. They are included for personal desktop use only. If you do not have
the rights to redistribute them, replace them before making a copy public.

- `hypr/wallpaper.png`
- `hypr/wallpapers/nothing-dark.png`, `nothing-light.png`
- `hypr/wallpapers/manga-dark.png`, `manga-light.png`
- `home/Pictures/wallpapers/wallpapers.jpg`
- `quickshell/nothing/assets/wallpaper.png`
- `fastfetch/pngs/tamaki.png`
- any other image or icon asset not listed as generated below

`scripts/gen-wallpaper.py` and `scripts/dot-wallpaper.py` can generate
Nothing-style wallpapers. Output generated entirely from those scripts is
original; output derived from a third-party input image inherits that image's
terms.

## Trademarks

“Nothing”, the Nothing glyphs and related marks are trademarks of Nothing
Technology Limited. This project is not affiliated with or endorsed by Nothing.
Package names and application names are used descriptively only.

## Fonts

No font files are vendored here. Fonts such as JetBrains Mono Nerd Font are
installed through the package lists in `packages/` and keep their own licenses.
