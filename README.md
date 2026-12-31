# Smoked Glass for KDE Plasma 6

A dark smoked glass desktop setup for KDE Plasma 6 on Wayland, paired with a frosted light companion mode. Built and tested on CachyOS.

It keeps native Plasma widgets intact instead of bolting on custom QML replacements, and switches between dark and light glass from KDE's built-in Dark Mode toggle. See [DESIGN.md](DESIGN.md) for the full color, typography, and glass specification.

## What is included

- Dark Smoked Glass and Frosted Light Glass themes for Plasma 6, synced with KDE's native Dark Mode toggle
- Native frosted glass styling for Plasma popovers, sliders, switches, and buttons
- Tuned KWin frosted glass blur, rounded windows, and tiling animations
- Adaptive top menu bar and floating bottom dock presets for Panel Colorizer
- Monochrome status icon overrides for WhiteSur
- Dark-locked Konsole profile with custom tab styling
- Optional Firefox minimal-chrome `user.js` and a Dolphin right-click `.pkg.tar.zst` installer

## Dependencies

Install these on Arch or CachyOS before running the installer:

```bash
paru -S darkly klassy kwin-effects-glass-git kwin-effects-geometry-change \
  plasma6-applets-panel-colorizer plasma6-applets-window-title \
  bibata-cursor-theme inter-font ttf-jetbrains-mono-nerd
```

You also need [WhiteSur Icon Theme](https://github.com/vinceliuice/WhiteSur-icon-theme) installed under `~/.local/share/icons/` if you want the optional monochrome status icon overrides.

## Installation

Run the installer from the repository root. It backs up existing configs before writing, merges KWin settings, enables the Dark/Light sync watcher, and applies Smoked Glass.

```bash
chmod +x install.sh
./install.sh
```

Optional flags:

- `--with-icons` installs the monochrome WhiteSur status icon overrides
- `--with-firefox` copies `extras/firefox/user.js` into your default Firefox profile
- `--with-dolphin-pacman` installs the Dolphin right-click `.pkg.tar.zst` installer
- `--all` enables all three optional extras
- `--no-apply` copies files without applying changes to the running Plasma session

After installing, open Panel Colorizer on your top bar and dock and load the `Smoked Glass Menu Bar` and `Smoked Glass Dock` presets.

## Uninstall

To remove Smoked Glass and restore your latest pre-install backup (or reset to KDE Breeze defaults if no backup exists):

```bash
chmod +x uninstall.sh
./uninstall.sh
```

Pass `--backup <dir>` to restore from a specific backup folder, `--no-restore-backup` to reset to Breeze defaults, or `--no-apply` to skip reloading Plasma and KWin.

## Usage and caveats

Switch themes from KDE's native Dark Mode toggle in the Brightness & Color applet, or from the terminal:

```bash
smoked-glass-theme dark
smoked-glass-theme light
smoked-glass-theme toggle
smoked-glass-theme status
```

A few details to keep in mind:

- `install.sh` keeps your current shell in Konsole if `fish` is not installed.
- Theme switching updates Panel Colorizer presets live over D-Bus without restarting `plasmashell`.
- Wallpapers are not included. Export `SMOKED_GLASS_DARK_WALLPAPER` and `SMOKED_GLASS_LIGHT_WALLPAPER` to swap wallpapers automatically on theme change.

## Credits

| Project | Author |
| --- | --- |
| [Darkly](https://github.com/Bali10050/darkly) | Bali10050 |
| [Klassy](https://github.com/paulmcauley/klassy) | paulmcauley |
| [kwin-effects-glass](https://github.com/4v3ngR/kwin-effects-glass) | 4v3ngR |
| [kwin4_effect_geometry_change](https://github.com/peterfajdiga/kwin4_effect_geometry_change) | peterfajdiga |
| [Plasma Panel Colorizer](https://github.com/luisbocanegra/plasma-panel-colorizer) | luisbocanegra |
| [Window Title Applet](https://github.com/dhruv8sh/plasma6-window-title-applet) | dhruv8sh |
| [WhiteSur Icon Theme](https://github.com/vinceliuice/WhiteSur-icon-theme) | vinceliuice |
| [Bibata Cursor Theme](https://github.com/ful1e5/Bibata_Cursor) | ful1e5 |
| [Inter](https://github.com/rsms/inter) | Rasmus Andersson (`rsms`) |
| [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts) | JetBrains, Nerd Fonts (`ryanoasis`) |

## License

The custom themes, presets, SVGs, and scripts in this repository are released under the [MIT License](LICENSE).
