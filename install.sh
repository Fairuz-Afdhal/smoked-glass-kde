#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config-backup-smoked-glass-$(date +%Y%m%d-%H%M%S)"

WITH_ICONS=false
WITH_FIREFOX=false
WITH_DOLPHIN_PACMAN=false
NO_APPLY=false
ASSUME_YES=false

usage() {
  cat << 'EOF'
Usage: ./install.sh [options]

Installs Smoked Glass and Frosted Light Glass for KDE Plasma 6.
Existing config files touched by this script are backed up automatically.

Options:
  --with-icons           Install custom monochrome WhiteSur status SVG overrides
  --with-firefox         Copy extras/firefox/user.js into detected Firefox profiles
  --with-dolphin-pacman  Install Dolphin right-click Arch package installer
  --all                  Enable all optional extras above
  --no-apply             Copy files without applying the theme live
  -y, --yes              Skip interactive prompts
  -h, --help             Show this help message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --with-icons) WITH_ICONS=true ;;
    --with-firefox) WITH_FIREFOX=true ;;
    --with-dolphin-pacman) WITH_DOLPHIN_PACMAN=true ;;
    --all)
      WITH_ICONS=true
      WITH_FIREFOX=true
      WITH_DOLPHIN_PACMAN=true
      ;;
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

backup_path() {
  local target="$1"
  if [[ -e "$target" ]]; then
    local rel="${target#"$HOME/"}"
    mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
    cp -a "$target" "$BACKUP_DIR/$rel"
  fi
}

check_dependencies() {
  local missing=()
  command -v kwriteconfig6 >/dev/null 2>&1 || missing+=("kconfig (kwriteconfig6)")
  command -v plasma-apply-colorscheme >/dev/null 2>&1 || missing+=("plasma-workspace")
  command -v klassy-settings >/dev/null 2>&1 || missing+=("klassy")

  if command -v pacman >/dev/null 2>&1; then
    for pkg in darkly klassy kwin-effects-glass-git kwin-effects-geometry-change \
      plasma6-applets-panel-colorizer plasma6-applets-window-title \
      bibata-cursor-theme inter-font ttf-jetbrains-mono-nerd; do
      pacman -Q "$pkg" >/dev/null 2>&1 || missing+=("$pkg")
    done
  fi

  if [[ ${#missing[@]} -gt 0 ]]; then
    echo "Warning: some recommended packages or tools were not found:"
    printf '  - %s\n' "${missing[@]}"
    echo "Install on Arch/CachyOS with:"
    echo "  paru -S darkly klassy kwin-effects-glass-git kwin-effects-geometry-change plasma6-applets-panel-colorizer plasma6-applets-window-title bibata-cursor-theme inter-font ttf-jetbrains-mono-nerd"
    echo
    if [[ "$ASSUME_YES" != true && -t 0 ]]; then
      read -r -p "Continue installing theme configs anyway? [y/N] " reply
      [[ "$reply" =~ ^[Yy]$ ]] || exit 1
    fi
  fi
}

merge_kwinrc() {
  local src="$REPO_DIR/config/kwinrc"
  local group=""
  while IFS= read -r line || [[ -n "$line" ]]; do
    [[ -z "$line" || "$line" == \#* ]] && continue
    if [[ "$line" =~ ^\[(.+)\]$ ]]; then
      group="${BASH_REMATCH[1]}"
      continue
    fi
    if [[ -n "$group" && "$line" == *=* ]]; then
      local key="${line%%=*}"
      local val="${line#*=}"
      kwriteconfig6 --file kwinrc --group "$group" --key "$key" "$val"
    fi
  done < "$src"
}

install_core() {
  echo "Backing up existing configs to $BACKUP_DIR ..."
  backup_path "$HOME/.config/darklyrc"
  backup_path "$HOME/.config/gtk-3.0/gtk.css"
  backup_path "$HOME/.config/gtk-4.0/gtk.css"
  backup_path "$HOME/.config/klassy"
  backup_path "$HOME/.config/konsole"
  backup_path "$HOME/.config/konsolerc"
  backup_path "$HOME/.config/krunnerrc"
  backup_path "$HOME/.config/ksplashrc"
  backup_path "$HOME/.config/kwinrc"
  backup_path "$HOME/.config/plasmanotifyrc"
  backup_path "$HOME/.config/panel-colorizer/presets/Smoked Glass Dock"
  backup_path "$HOME/.config/panel-colorizer/presets/Smoked Glass Menu Bar"
  backup_path "$HOME/.config/panel-colorizer/presets/Smoked Glass Menu Bar Clear"
  backup_path "$HOME/.config/systemd/user/smoked-glass-sync.path"
  backup_path "$HOME/.config/systemd/user/smoked-glass-sync.service"
  backup_path "$HOME/.local/share/konsole/SmokedGlass.profile"
  backup_path "$HOME/.local/share/konsole/SmokedGlass.colorscheme"

  mkdir -p \
    "$HOME/.local/bin" \
    "$HOME/.local/share/color-schemes" \
    "$HOME/.local/share/konsole" \
    "$HOME/.local/share/plasma/desktoptheme" \
    "$HOME/.local/share/plasma/look-and-feel" \
    "$HOME/.config/klassy" \
    "$HOME/.config/konsole" \
    "$HOME/.config/panel-colorizer/presets" \
    "$HOME/.config/systemd/user"

  cp "$REPO_DIR/local/bin/smoked-glass-theme" "$HOME/.local/bin/smoked-glass-theme"
  cp "$REPO_DIR/local/bin/restore-smoked-glass" "$HOME/.local/bin/restore-smoked-glass"
  cp "$REPO_DIR/local/bin/smoked-glass-fetch" "$HOME/.local/bin/smoked-glass-fetch"
  chmod +x "$HOME/.local/bin/smoked-glass-theme" "$HOME/.local/bin/restore-smoked-glass" "$HOME/.local/bin/smoked-glass-fetch"

  cp "$REPO_DIR/local/share/color-schemes/"*.colors "$HOME/.local/share/color-schemes/"
  cp "$REPO_DIR/local/share/konsole/"* "$HOME/.local/share/konsole/"

  # Keep user's default shell if fish is not installed
  if [[ ! -x /usr/bin/fish ]]; then
    local fallback_shell="${SHELL:-/bin/bash}"
    sed -i "s|^Command=/usr/bin/fish$|Command=$fallback_shell|" "$HOME/.local/share/konsole/SmokedGlass.profile"
  fi

  cp -r "$REPO_DIR/local/share/plasma/desktoptheme/SmokedGlassDock" "$HOME/.local/share/plasma/desktoptheme/"
  cp -r "$REPO_DIR/local/share/plasma/desktoptheme/FrostedGlassLight" "$HOME/.local/share/plasma/desktoptheme/"
  cp -r "$REPO_DIR/local/share/plasma/look-and-feel/org.smokedglass.desktop" "$HOME/.local/share/plasma/look-and-feel/"
  cp -r "$REPO_DIR/local/share/plasma/look-and-feel/org.frostedglass.light.desktop" "$HOME/.local/share/plasma/look-and-feel/"

  cp "$REPO_DIR/config/darklyrc" "$HOME/.config/darklyrc"
  cp "$REPO_DIR/config/klassy/"* "$HOME/.config/klassy/"
  cp -r "$REPO_DIR/config/panel-colorizer/presets/Smoked Glass Dock" "$HOME/.config/panel-colorizer/presets/"
  cp -r "$REPO_DIR/config/panel-colorizer/presets/Smoked Glass Menu Bar" "$HOME/.config/panel-colorizer/presets/"
  cp -r "$REPO_DIR/config/panel-colorizer/presets/Smoked Glass Menu Bar Clear" "$HOME/.config/panel-colorizer/presets/"

  cp -r "$REPO_DIR/config/konsole/"* "$HOME/.config/konsole/"
  sed -i "s|\$HOME|$HOME|g" "$HOME/.config/konsole/smoked-glass-tabs.css"
  sed "s|\$HOME|$HOME|g" "$REPO_DIR/config/konsolerc" > "$HOME/.config/konsolerc"

  if command -v kwriteconfig6 >/dev/null 2>&1; then
    merge_kwinrc
    kwriteconfig6 --file plasmanotifyrc --group Notifications --key PopupPosition TopRight
    kwriteconfig6 --file ksplashrc --group KSplash --key Engine none
    kwriteconfig6 --file ksplashrc --group KSplash --key Theme None
    kwriteconfig6 --file krunnerrc --group General --key FreeFloating true
    kwriteconfig6 --file krunnerrc --group General --key RetainPriorSearch false
    kwriteconfig6 --file krunnerrc --group General --key ActivateWhenTypingOnDesktop true
  else
    echo "Skipping kwinrc/shell config merge (kwriteconfig6 not found)."
  fi

  # Sync GTK3/GTK4 window decoration imports for Klassy titlebar buttons
  for gtkver in gtk-3.0 gtk-4.0; do
    mkdir -p "$HOME/.config/$gtkver"
    local css="$HOME/.config/$gtkver/gtk.css"
    touch "$css"
    grep -Fq "window_decorations.css" "$css" || printf "\n@import 'window_decorations.css';\n" >> "$css"
  done
  if [[ -d "$HOME/.config/gtk-3.0/assets" ]]; then
    if [[ ! -e "$HOME/.config/gtk-4.0/assets" ]]; then
      ln -s ../gtk-3.0/assets "$HOME/.config/gtk-4.0/assets"
    elif [[ -d "$HOME/.config/gtk-4.0/assets" && ! -L "$HOME/.config/gtk-4.0/assets" && -z "$(ls -A "$HOME/.config/gtk-4.0/assets")" ]]; then
      rmdir "$HOME/.config/gtk-4.0/assets" && ln -s ../gtk-3.0/assets "$HOME/.config/gtk-4.0/assets"
    fi
  fi

  cp "$REPO_DIR/config/systemd/user/smoked-glass-sync.path" "$HOME/.config/systemd/user/"
  cp "$REPO_DIR/config/systemd/user/smoked-glass-sync.service" "$HOME/.config/systemd/user/"
}

install_icons() {
  if [[ ! -d "$HOME/.local/share/icons/WhiteSur" ]]; then
    echo "Skipping icon overrides: ~/.local/share/icons/WhiteSur not found."
    return
  fi

  echo "Installing monochrome WhiteSur status SVG overrides ..."
  while IFS= read -r src; do
    local rel="${src#"$REPO_DIR/local/share/icons/"}"
    local dest="$HOME/.local/share/icons/$rel"
    mkdir -p "$(dirname "$dest")"
    if [[ -e "$dest" && ! -e "${dest}.bak-whitesur" ]]; then
      cp -a "$dest" "${dest}.bak-whitesur"
    fi
    cp "$src" "$dest"
  done < <(find "$REPO_DIR/local/share/icons" -type f -name "*.svg" | sort)

  rm -f "$HOME/.cache/icon-cache.kcache"
  command -v kbuildsycoca6 >/dev/null 2>&1 && kbuildsycoca6 --noincremental >/dev/null 2>&1 || true
}

install_dolphin_pacman() {
  echo "Installing Dolphin right-click pacman service menu ..."
  mkdir -p "$HOME/.local/share/mime/packages" "$HOME/.local/share/kio/servicemenus"
  cp "$REPO_DIR/extras/dolphin-pacman/arch-pacman-package.xml" "$HOME/.local/share/mime/packages/"
  cp "$REPO_DIR/extras/dolphin-pacman/pacman-install.desktop" "$HOME/.local/share/kio/servicemenus/"
  chmod +x "$HOME/.local/share/kio/servicemenus/pacman-install.desktop"
  command -v update-mime-database >/dev/null 2>&1 && update-mime-database "$HOME/.local/share/mime" || true
}

install_firefox() {
  local found=0
  for base in "$HOME/.config/mozilla/firefox" "$HOME/.mozilla/firefox"; do
    [[ -d "$base" ]] || continue
    for prof in "$base"/*.default-release "$base"/*.default; do
      [[ -d "$prof" ]] || continue
      found=1
      backup_path "$prof/user.js"
      cp "$REPO_DIR/extras/firefox/user.js" "$prof/user.js"
      echo "Installed Firefox user.js to $prof"
    done
  done
  if [[ "$found" -eq 0 ]]; then
    echo "Skipping Firefox user.js: no default Firefox profile found."
  fi
}

apply_live() {
  if command -v systemctl >/dev/null 2>&1; then
    systemctl --user daemon-reload || true
    systemctl --user enable --now smoked-glass-sync.path || true
  fi

  if command -v klassy-settings >/dev/null 2>&1; then
    klassy-settings -w "Smoked Glass" >/dev/null 2>&1 || true
  fi

  if command -v plasma-apply-colorscheme >/dev/null 2>&1; then
    "$HOME/.local/bin/restore-smoked-glass" || true
  fi

  if command -v qdbus6 >/dev/null 2>&1; then
    qdbus6 org.kde.KWin /KWin reconfigure >/dev/null 2>&1 || true
    qdbus6 org.kde.KWin /Effects unloadEffect glass >/dev/null 2>&1 || true
    qdbus6 org.kde.KWin /Effects loadEffect glass >/dev/null 2>&1 || true
  fi
}

check_dependencies
install_core
[[ "$WITH_ICONS" == true ]] && install_icons
[[ "$WITH_DOLPHIN_PACMAN" == true ]] && install_dolphin_pacman
[[ "$WITH_FIREFOX" == true ]] && install_firefox
[[ "$NO_APPLY" == false ]] && apply_live

echo
echo "Smoked Glass installed. Backup saved to: $BACKUP_DIR"
echo "Make sure ~/.local/bin is in your PATH, then select the Smoked Glass Menu Bar"
echo "and Smoked Glass Dock presets in Panel Colorizer."
