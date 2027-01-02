#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR=""
RESTORE_BACKUP=true
NO_APPLY=false
ASSUME_YES=false

usage() {
  cat << 'EOF'
Usage: ./uninstall.sh [options]

Removes Smoked Glass and Frosted Light Glass files installed by install.sh,
restores WhiteSur icon backups, and restores the latest pre-install config
backup if one exists (or resets to KDE Breeze defaults).

Options:
  --backup <dir>       Restore configs from a specific backup directory
  --no-restore-backup  Do not restore a ~/.config-backup-smoked-glass-* backup
  --no-apply           Remove/restore files without reloading Plasma or KWin
  -y, --yes            Skip confirmation prompt
  -h, --help           Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --backup)
      [[ $# -ge 2 ]] || { echo "--backup requires a directory path" >&2; exit 1; }
      BACKUP_DIR="$2"
      shift
      ;;
    --no-restore-backup) RESTORE_BACKUP=false ;;
    --no-apply) NO_APPLY=true ;;
    -y|--yes) ASSUME_YES=true ;;
    -h|--help) usage; exit 0 ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 1
      ;;
  esac
  shift
done

if [[ "$ASSUME_YES" != true && -t 0 ]]; then
  read -r -p "Uninstall Smoked Glass theme files and watcher? [y/N] " reply
  [[ "$reply" =~ ^[Yy]$ ]] || exit 0
fi

# Stop and remove Dark/Light sync watcher
if [[ "$NO_APPLY" == false ]] && command -v systemctl >/dev/null 2>&1; then
  systemctl --user disable --now smoked-glass-sync.path >/dev/null 2>&1 || true
  systemctl --user stop smoked-glass-sync.service >/dev/null 2>&1 || true
fi
rm -f \
  "$HOME/.config/systemd/user/smoked-glass-sync.path" \
  "$HOME/.config/systemd/user/smoked-glass-sync.service" \
  "$HOME/.cache/smoked-glass-last-mode" \
  "$HOME/.cache/smoked-glass-fetch.queue"
if [[ "$NO_APPLY" == false ]] && command -v systemctl >/dev/null 2>&1; then
  systemctl --user daemon-reload >/dev/null 2>&1 || true
fi

# Remove Smoked Glass scripts, themes, presets, and Konsole styling
rm -f \
  "$HOME/.local/bin/smoked-glass-theme" \
  "$HOME/.local/bin/restore-smoked-glass" \
  "$HOME/.local/bin/smoked-glass-fetch" \
  "$HOME/.local/share/color-schemes/SmokedGlass.colors" \
  "$HOME/.local/share/color-schemes/FrostedGlassLight.colors" \
  "$HOME/.local/share/konsole/SmokedGlass.profile" \
  "$HOME/.local/share/konsole/SmokedGlass.colorscheme" \
  "$HOME/.config/klassy/Smoked_Glass.klpw" \
  "$HOME/.config/konsole/smoked-glass-tabs.css" \
  "$HOME/.config/konsole/icons/tab-close.svg" \
  "$HOME/.config/konsole/icons/tab-close-hover.svg" \
  "$HOME/.config/konsole/icons/tab-close-pressed.svg"

rm -rf \
  "$HOME/.local/share/plasma/desktoptheme/SmokedGlassDock" \
  "$HOME/.local/share/plasma/desktoptheme/FrostedGlassLight" \
  "$HOME/.local/share/plasma/look-and-feel/org.smokedglass.desktop" \
  "$HOME/.local/share/plasma/look-and-feel/org.frostedglass.light.desktop" \
  "$HOME/.config/panel-colorizer/presets/Smoked Glass Dock" \
  "$HOME/.config/panel-colorizer/presets/Smoked Glass Menu Bar" \
  "$HOME/.config/panel-colorizer/presets/Smoked Glass Menu Bar Clear"

# Remove optional Dolphin pacman installer if present
if [[ -f "$HOME/.local/share/kio/servicemenus/pacman-install.desktop" || -f "$HOME/.local/share/mime/packages/arch-pacman-package.xml" ]]; then
  rm -f \
    "$HOME/.local/share/kio/servicemenus/pacman-install.desktop" \
    "$HOME/.local/share/mime/packages/arch-pacman-package.xml"
  command -v update-mime-database >/dev/null 2>&1 && update-mime-database "$HOME/.local/share/mime" || true
fi

# Remove Smoked Glass Firefox user.js only if it matches our header
for base in "$HOME/.config/mozilla/firefox" "$HOME/.mozilla/firefox"; do
  [[ -d "$base" ]] || continue
  for prof in "$base"/*.default-release "$base"/*.default; do
    [[ -f "$prof/user.js" ]] || continue
    if head -n 1 "$prof/user.js" | grep -q "^// Smoked Glass Firefox chrome cleanup"; then
      rm -f "$prof/user.js"
      echo "Removed Smoked Glass user.js from $prof"
    fi
  done
done

# Restore backed-up WhiteSur icon SVGs
restored_icons=0
if [[ -d "$HOME/.local/share/icons" ]]; then
  while IFS= read -r bak; do
    orig="${bak%.bak-whitesur}"
    mv -f "$bak" "$orig"
    restored_icons=$((restored_icons + 1))
  done < <(find "$HOME/.local/share/icons" -type f -name "*.bak-whitesur" | sort)
fi
if [[ "$restored_icons" -gt 0 ]]; then
  echo "Restored $restored_icons WhiteSur icon backup(s)."
  rm -f "$HOME/.cache/icon-cache.kcache"
  command -v kbuildsycoca6 >/dev/null 2>&1 && kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
fi

# Restore pre-install config backup if requested and available
if [[ "$RESTORE_BACKUP" == true ]]; then
  if [[ -z "$BACKUP_DIR" ]]; then
    BACKUP_DIR="$(ls -1dt "$HOME"/.config-backup-smoked-glass-* 2>/dev/null | head -n 1 || true)"
  fi
  if [[ -n "$BACKUP_DIR" && -d "$BACKUP_DIR" ]]; then
    echo "Restoring backed-up configs from $BACKUP_DIR ..."
    cp -a "$BACKUP_DIR/." "$HOME/"
  else
    echo "No pre-install backup found; falling back to KDE Breeze defaults."
    RESTORE_BACKUP=false
  fi
fi

# Reset live KDE session if requested
if [[ "$NO_APPLY" == false ]]; then
  if [[ "$RESTORE_BACKUP" == false ]]; then
    command -v plasma-apply-colorscheme >/dev/null 2>&1 && plasma-apply-colorscheme BreezeDark >/dev/null 2>&1 || true
    command -v plasma-apply-desktoptheme >/dev/null 2>&1 && plasma-apply-desktoptheme default >/dev/null 2>&1 || true
    if command -v kwriteconfig6 >/dev/null 2>&1; then
      kwriteconfig6 --file kdeglobals --group KDE --key widgetStyle Breeze || true
      kwriteconfig6 --file kdeglobals --group KDE --key LookAndFeelPackage org.kde.breezedark.desktop || true
      kwriteconfig6 --file kdeglobals --group KDE --key DefaultDarkLookAndFeel org.kde.breezedark.desktop || true
      kwriteconfig6 --file kdeglobals --group KDE --key DefaultLightLookAndFeel org.kde.breeze.desktop || true
      kwriteconfig6 --file kdeglobals --group Icons --key Theme breeze-dark || true
      kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.breeze || true
      kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme Breeze || true
      kwriteconfig6 --file kwinrc --group Plugins --key glassEnabled false || true
      kwriteconfig6 --file kwinrc --group Plugins --key blurEnabled true || true
    fi
  fi

  if command -v qdbus6 >/dev/null 2>&1; then
    qdbus6 org.kde.KWin /KWin reconfigure >/dev/null 2>&1 || true
  fi
  if command -v systemctl >/dev/null 2>&1; then
    systemctl --user reset-failed plasma-plasmashell.service >/dev/null 2>&1 || true
    systemctl --user restart plasma-plasmashell.service >/dev/null 2>&1 || true
  fi
fi

echo
echo "Smoked Glass uninstalled."
