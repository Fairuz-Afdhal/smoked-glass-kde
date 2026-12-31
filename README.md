# Smoked Glass for KDE Plasma 6

A dark smoked glass desktop setup for KDE Plasma 6 on Wayland, paired with a frosted light companion mode. Built and tested on CachyOS (KDE Plasma 6.8.4).

The goal is a translucent KDE desktop that stays legible over dark apps, keeps native Plasma widgets intact instead of bolting on custom QML replacements, and switches between dark and light glass from KDE's built-in Dark Mode toggle.

## What is included

- Dark Smoked Glass and Frosted Light Glass themes for Plasma 6, paired with KDE's native Dark Mode toggle
- Warp-free KWin blur, subtle glass noise, 12px rounded windows, and smooth window tiling animations
- 28px obsidian top menu bar and floating bottom dock presets for Panel Colorizer
- Monochrome status icon overrides for WhiteSur (wired LAN globe and half-contrast circle for Brightness/Dark Mode)
- Dark-locked Konsole profile with custom circular tab close buttons and `Ctrl + Click` links
- Optional Firefox minimal-chrome `user.js` and a Dolphin right-click `.pkg.tar.zst` installer

## Dependencies

Install these on Arch or CachyOS before copying configs (via `pacman` and your AUR helper):

```bash
paru -S darkly klassy kwin-effects-glass-git kwin-effects-geometry-change \
  plasma6-applets-panel-colorizer plasma6-applets-window-title \
  bibata-cursor-theme inter-font ttf-jetbrains-mono-nerd
```

You also need [WhiteSur Icon Theme](https://github.com/vinceliuice/WhiteSur-icon-theme) installed under `~/.local/share/icons/` if you want the custom wired LAN and brightness SVG overrides.

## Installation

Run the installer script from the repository root. It backs up any existing configs it touches to `~/.config-backup-smoked-glass-<timestamp>`, merges only the theme's KWin sections into `~/.config/kwinrc`, enables the Dark/Light sync watcher, and applies Smoked Glass.

```bash
chmod +x install.sh
./install.sh
```

Optional flags:

- `--with-icons` installs the monochrome WhiteSur status SVG overrides (backing up each original file as `.bak-whitesur`)
- `--with-firefox` copies `extras/firefox/user.js` into your default Firefox profile
- `--with-dolphin-pacman` installs the Dolphin right-click `.pkg.tar.zst` installer
- `--all` enables all three optional extras
- `--no-apply` copies files without applying changes to the running Plasma session

After installing, open Panel Colorizer on your top bar and dock and load the `Smoked Glass Menu Bar` and `Smoked Glass Dock` presets.

## Uninstall

To remove Smoked Glass, restore backed-up WhiteSur SVGs, and restore your latest pre-install backup (or reset to KDE Breeze defaults if no backup exists):

```bash
chmod +x uninstall.sh
./uninstall.sh
```

Pass `--backup <dir>` to restore from a specific backup folder, `--no-restore-backup` to reset straight to Breeze defaults, or `--no-apply` to skip reloading Plasma and KWin.

## Usage and caveats

Switch themes from KDE's native Dark Mode toggle inside the Brightness & Color applet, or from the terminal:

```bash
smoked-glass-theme dark
smoked-glass-theme light
smoked-glass-theme toggle
smoked-glass-theme status
```

A few details to keep in mind:

- `install.sh` keeps your current shell in `SmokedGlass.profile` if `/usr/bin/fish` is not installed.
- Theme switching pushes updated Panel Colorizer presets live over D-Bus without restarting `plasmashell` (falling back to a shell restart only if Panel Colorizer's D-Bus service is disabled).
- Wallpapers are not included or changed by default. To swap wallpapers automatically on theme change, export `SMOKED_GLASS_DARK_WALLPAPER` and `SMOKED_GLASS_LIGHT_WALLPAPER` in your environment.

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
