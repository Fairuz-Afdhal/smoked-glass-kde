---
name: Smoked Glass for KDE Plasma 6
description: Dark Smoked Glass and Frosted Light Glass desktop design system for KDE Plasma 6 on Wayland.
colors:
  focus-cyan: "#38bdf8"
  focus-sky: "#0284c7"
  focus-ice: "#7dd3fc"
  night-backdrop: "#0d1117"
  night-canvas: "#0f141d"
  night-view: "#151c28"
  night-surface: "#1e293b"
  elevated-chrome: "#242d3d"
  daylight-glass: "#f8fafc"
  daylight-surface: "#f1f5f9"
  daylight-chrome: "#dce4ef"
  ink-light: "#f1f5f9"
  ink-bright: "#f8fafc"
  ink-muted: "#94a3b8"
  ink-dark: "#0f172a"
  ink-dark-muted: "#475569"
  status-positive: "#4ade80"
  status-positive-light: "#16a34a"
  status-warning: "#f59e0b"
  status-warning-light: "#d97706"
  status-negative: "#ef4444"
  status-negative-light: "#dc2626"
  status-visited: "#c084fc"
typography:
  topbar-app:
    fontFamily: "Inter, sans-serif"
    fontSize: "13px"
    fontWeight: 700
    lineHeight: 1.2
  topbar-menu:
    fontFamily: "Inter, sans-serif"
    fontSize: "13px"
    fontWeight: 500
    lineHeight: 1.2
  titlebar:
    fontFamily: "Inter, sans-serif"
    fontSize: "13px"
    fontWeight: 600
    lineHeight: 1.2
  body:
    fontFamily: "Inter, sans-serif"
    fontSize: "13px"
    fontWeight: 400
    lineHeight: 1.4
  caption:
    fontFamily: "Inter, sans-serif"
    fontSize: "11.5px"
    fontWeight: 500
    lineHeight: 1.35
  terminal:
    fontFamily: "JetBrainsMono Nerd Font, monospace"
    fontSize: "13px"
    fontWeight: 400
    lineHeight: 1.35
rounded:
  button: "9px"
  list-row: "10px"
  window: "12px"
  popup: "16px"
  dock: "18px"
  pill: "999px"
spacing:
  xs: "4px"
  sm: "6px"
  md: "8px"
  lg: "14px"
  xl: "20px"
components:
  topbar-maximized-dark:
    backgroundColor: "{colors.elevated-chrome}"
    textColor: "{colors.ink-bright}"
    typography: "{typography.topbar-menu}"
    height: "28px"
    padding: "0px 14px"
  topbar-maximized-light:
    backgroundColor: "{colors.daylight-chrome}"
    textColor: "{colors.ink-dark}"
    typography: "{typography.topbar-menu}"
    height: "28px"
    padding: "0px 14px"
  dock-dark:
    backgroundColor: "{colors.night-canvas}"
    rounded: "{rounded.dock}"
    padding: "2px 8px"
  dock-light:
    backgroundColor: "{colors.daylight-glass}"
    rounded: "{rounded.dock}"
    padding: "2px 8px"
  popup-dark:
    backgroundColor: "{colors.night-backdrop}"
    textColor: "{colors.ink-light}"
    rounded: "{rounded.popup}"
    padding: "14px"
  popup-light:
    backgroundColor: "{colors.daylight-glass}"
    textColor: "{colors.ink-dark}"
    rounded: "{rounded.popup}"
    padding: "14px"
  glass-button-dark:
    backgroundColor: "{colors.night-surface}"
    textColor: "{colors.ink-light}"
    typography: "{typography.body}"
    rounded: "{rounded.button}"
    padding: "6px 10px"
  glass-button-dark-hover:
    backgroundColor: "{colors.elevated-chrome}"
    textColor: "{colors.ink-bright}"
    rounded: "{rounded.button}"
    padding: "6px 10px"
  glass-button-light:
    backgroundColor: "{colors.daylight-surface}"
    textColor: "{colors.ink-dark}"
    typography: "{typography.body}"
    rounded: "{rounded.button}"
    padding: "6px 10px"
  konsole-tab-active:
    backgroundColor: "{colors.night-surface}"
    textColor: "{colors.ink-bright}"
    typography: "{typography.caption}"
    rounded: "{rounded.button}"
    padding: "6px 10px 6px 14px"
---

# Design System: Smoked Glass for KDE Plasma 6

## Overview

**Creative North Star: "Tinted Liquid Glass"**

Smoked Glass treats the KDE Plasma 6 Wayland desktop as a stack of refractive frosted glass sheets rather than flat opaque rectangles. Every surface keeps real optical translucency, a thin top-lit specular rim, and calm tonal separation so desktop wallpapers and stacked windows create genuine Z-depth without compromising text readability. System chrome adapts to context: the top menu bar stays clear over the desktop in Dark Mode and transitions into an elevated frosted sheet the moment a window maximizes underneath it.

The system pairs **Dark Smoked Glass** (`org.smokedglass.desktop`) with **Frosted Glass Light** (`org.frostedglass.light.desktop`) behind KDE's native Dark Mode toggle, syncing KWin glass tint, Klassy titlebar opacity, GTK dark preference, and Panel Colorizer presets live over D-Bus in roughly 300ms with no `plasmashell` restart. Every interaction remains 100% native Plasma 6 (pure desktop theme SVGs, Klassy, Darkly, and Panel Colorizer) instead of brittle QML widget forks or third-party Apple knockoff applets.

Confirmed visual anti-references: heavy optical refraction that warps text inside windows, rainbow chromatic aberration (`RefractionRGBFringing` stays at `0.0`), fake Apple logos or knockoff Control Center widgets, opaque inactive windows that collapse multi-window depth, and thick white hover boxes behind dock icons.

**Key Characteristics:**
- Layered translucency where navigation chrome (sidebars, toolbars, popups) is airier than content canvases.
- Concentric corner geometry stepping from 9px controls to 12px windows, 16px popups, and an 18px floating dock.
- Native Plasma 6 SVG controls (`slider`, `switch`, `button`, `listitem`, `plasmoidheading`) shared identically across Brightness & Color, Volume, Network, Notifications, and Calendar.
- Adaptive 28px top bar that separates OS chrome from maximized dark and light app headers through a deliberate tonal step and downward elevation shadow.
- Permanently Dark Smoked Glass terminal (`Konsole`) so terminal legibility never degrades when switching to Light Mode.

## Colors

The palette pairs cool obsidian neutrals in Dark Mode and crisp alpine whites in Light Mode with a single restrained sky-cyan accent for focus, sliders, and active toggles, plus semantic traffic-light states strictly on hovered window controls.

### Primary
- **Focus Cyan** (`#38bdf8`): Dark Mode primary accent for active slider fills, ON switch tracks, Konsole active tab underline, focus rings, and links.
- **Focus Sky** (`#0284c7`): Light Mode primary accent and selection fill, chosen to hold WCAG AA contrast against frosted white surfaces.
- **Focus Ice** (`#7dd3fc`): Dark Mode hover highlight for interactive borders and focus outlines.

### Neutral
- **Night Backdrop** (`#0d1117`): Dark Mode Plasma popup glass base (`66%` opacity) and KWin glass tint (`#140D1117`, `8%` veil).
- **Night Canvas** (`#0f141d`): Primary Dark Mode window, header, dock (`54%` opacity), and Konsole background base.
- **Night View** (`#151c28`): Dark Mode content view background and inactive window tint (`Dolphin` file list, inactive titlebar blend).
- **Night Surface** (`#1e293b`): Dark Mode button fill, tooltip alternate surface, and active Konsole tab pill (`90%` opacity).
- **Elevated Chrome** (`#242d3d`): Maximized Dark Mode top bar frosted slate (`78%` opacity), intentionally one tonal step lighter than dark app headers (`#0f141d` / `#1c1b22`) so users never misclick between the OS bar and app tabs.
- **Daylight Glass** (`#f8fafc`): Light Mode base for Plasma popups (`80%` opacity), desktop top bar mist (`68%` opacity), dock (`66%` opacity), and KWin light tint (`#40F8FAFC`).
- **Daylight Surface** (`#f1f5f9`): Light Mode button fill, inactive header, and alternate list background.
- **Daylight Chrome** (`#dce4ef`): Maximized Light Mode top bar frosted silver-slate (`82%` opacity), one cool step darker than white browser tabs.
- **Ink Light** (`#f1f5f9`) and **Ink Bright** (`#f8fafc`): Primary Dark Mode text and top-bar iconography.
- **Ink Muted** (`#94a3b8`): Secondary Dark Mode metadata, inactive tab labels, and disabled hints.
- **Ink Dark** (`#0f172a`) and **Ink Dark Muted** (`#475569`): Primary and secondary Light Mode text and monochrome top-bar glyphs.

### Semantic
- **Status Positive** (`#4ade80` dark / `#16a34a` light): Positive feedback and Klassy Maximize hover fill (`rgb(34, 197, 94)` / press `rgb(22, 163, 74)`).
- **Status Warning** (`#f59e0b` dark / `#d97706` light): Attention indicators, dock attention dot (`#fbbf24`), and Klassy Minimize hover fill (`rgb(245, 158, 11)`).
- **Status Negative** (`#ef4444` dark / `#dc2626` light): Destructive actions, Konsole tab close hover/press disc, and Klassy Close hover fill (`rgb(239, 68, 68)`).
- **Status Visited** (`#c084fc`): Visited links in Dark Mode (`#7c3aed` in Light Mode).

### Named Rules
**The Tonal Separation Rule.** Never place pitch-black OS chrome directly above dark app headers. When a window maximizes, the OS top bar must step one tonal band away from app chrome (`#242d3d` in Dark Mode, `#dce4ef` in Light Mode) and carry a `1px` specular bottom edge (`22%` white / `18%` slate).

**The Dark-Locked Terminal Rule.** Konsole remains locked to `SmokedGlass` (`#0e1116` at `70%` opacity) even when the desktop switches to Frosted Glass Light, keeping ANSI colors and code contrast predictable across both themes.

## Typography

**UI & Chrome Font:** `Inter` across Plasma panels, window titlebars, GTK apps, and Konsole tab labels for clean geometric clarity at compact desktop sizes (`10pt` / `13px`).
**Terminal Font:** `JetBrainsMono Nerd Font` (`10pt` / `13px`, `LineSpacing=1`) in Konsole for legible code, box-drawing characters, and Nerd Font status glyphs.

### Hierarchy
- **Top Bar Active App** (`Inter`, `700` bold, `13px`, `1.2` line-height): Anchors the left side of the 28px menu bar next to the 9-dot app grid; app icon hidden (`visible=false`) to prevent vertical clipping.
- **Top Bar Global Menu & Clock** (`Inter`, `500` medium / `600` semibold clock, `13px` / `10pt`): Keeps menu actions and the right-anchored clock balanced on one baseline.
- **Window Titlebar** (`Inter`, `600` semibold, `13px`): Centered titlebar label with no redundant top-left window icon.
- **UI Body** (`Inter`, `400` regular, `13px`, `1.4` line-height): Primary text inside Dolphin, Plasma popups, dialogs, and switches.
- **Captions & Tab Labels** (`Inter`, `500` medium, `11.5px` / `9.5pt`, `1.35` line-height): Secondary popup subtitles (`Switch to Frosted Glass Light`, schedule timestamps) and Konsole tab text (`600` semibold when active).
- **Terminal** (`JetBrainsMono Nerd Font`, `400` regular, `13px`, `1.35` line-height): All Konsole terminal content with `Ctrl + Click` link activation to prevent accidental clicks.

## Layout

Desktop chrome follows a compact, predictable shell grid tuned for Operate workflows across single or dual monitors.

- **Top Menu Bar:** Full-width `28px` height, flush to the top screen edge, with `14px` left/right horizontal padding and `8px` widget spacing (`28px` system tray cell size). Left side holds the 9-dot app grid, bold active app title, and global menu; right side separates active background apps (`12px` fixed spacer) from native monochrome status icons (`Globe LAN / Wi-Fi`, `Volume`, `Half-Contrast ◑`, `Notifications`, `Clock`).
- **Secondary Monitor Top Bar:** Full-width `28px` flush bar carrying only the screen-filtered active app name (`Desktop` fallback) on the left and a matching clock on the right.
- **Floating Bottom Dock:** Centered auto-dodge pill (`2px` top/bottom, `8px` left/right padding, `3px` bottom lift) containing icon-only task items with a single `4px` running dot underneath active or open apps.
- **Native Top-Bar Popovers:** Compact floating cards sized to content (`14px` internal SVG frame margins) with zero dead bottom whitespace: Brightness & Color (`440x272`), Volume (`420x390`), Network (`356x397`), Notifications (`380x489`).
- **Window Tiling:** KWin tiling uses `4px` padding and smooth window-geometry animations (`kwin4_effect_geometry_change`), keeping maximized windows flush under the `28px` top bar (`RoundCornersOfMaximizedWindows=false`).

## Elevation & Depth

**Philosophy: Layered optical planes.** Depth comes from calibrated glass translucency, backdrop blur vibrancy, crisp `1px` specular edges, and selective shadows only where elevated OS chrome meets maximized applications underneath. Inactive Qt windows stay translucent (`OpaqueInactiveWindows=false`) so stacked windows preserve real Z-depth.

### Optical Glass Parameters (`kwin-effects-glass`)
- **Window & Popup Blur:** `BlurStrength=8`, `DecorationBlurStrength=8`, `NoiseStrength=2` (micro-frost grain to eliminate dark-gradient banding), `Saturation=1.58` (`OklabSaturation=true`), `Brightness=1.05`, `Contrast=1.06`.
- **Dock Blur:** `DockBlurStrength=10`, `DockNoiseStrength=2` so colorful dock icons pop over busy wallpapers.
- **Edge-Only Refraction Bevel:** `PhysicallyBasedRefraction=true`, `RefractionEdgeSize=6`, `RefractionStrength=3`, `RefractionOffsetStrength=3`, `RefractionBevelIntensity=3`, `RefractionRGBFringing=0.0`, `RimGlow=true`, `RimWidth=10`, `RimSpecular=false`. Only the outermost 6px bezel catches optical light; interior text stays completely unwarped.
- **Surface Opacity Ladder:**
  - Dolphin navigation sidebar: `48%` (`DolphinSidebarOpacity=48`)
  - Floating dock: `54%` dark / `66%` light
  - Klassy titlebar: `56%` active / `68%` inactive dark; `78%` active / `86%` inactive light
  - Menus, tabs, toolbars: `62%` (`MenuOpacity=66`)
  - Plasma popups: `66%` dark / `80%` light (`[AdaptiveTransparency] enabled=false` so popups always stay blurred)
  - Konsole canvas: `70%` (dark-locked)
  - Dolphin content view: `72%` (`DolphinViewOpacity=72`)
  - Maximized top menu bar: `78%` dark (`#242d3d`) / `82%` light (`#dce4ef`)

### Shadow Vocabulary
- **Window Ambient Shadow:** `Darkly` `ShadowSize=ShadowLarge`, `ShadowStrength=210` with Klassy active window outline (`WindowOutlineContrastOpacityActive=52`, `WindowOutlineAccentWithContrastOpacityActive=65`, `WindowOutlineContrastOpacityInactive=24`).
- **Maximized Top Bar Elevation Shadow:** `0 2px 6px rgba(0, 0, 0, 0.45)` in Dark Mode and `0 2px 6px rgba(0, 0, 0, 0.22)` in Light Mode, applied exclusively when a window maximizes or touches the top bar.
- **Desktop Top Bar Text Shadow (Dark Mode only):** `0 1px 4px rgba(0, 0, 0, 0.55)` behind floating white text when the top bar is `0%` transparent over the wallpaper.

### Named Rules
**The Layered Translucency Rule.** Navigation chrome and floating controls sit lower on the opacity ladder (`48%` to `66%`) than primary reading and file surfaces (`70%` to `72%`), while inactive windows never collapse to opaque slabs (`OpaqueInactiveWindows=false`).

## Shapes

Every curved container follows a deliberate concentric progression so nested controls feel machined from one system:

- **Buttons & Konsole Tabs:** `9px` radius (`widgets/button.svg`, `smoked-glass-tabs.css`).
- **Popup List Row Hover:** `10px` radius (`widgets/listitem.svg`).
- **Application Windows:** `12px` radius (`darklyrc`, `Smoked_Glass.klpw`), with KWin glass blur matched at `14px` (`TopCornerRadius=14`, `BottomCornerRadius=14`, `UseDeclaredCornerRadius=false`, `DynamicCorners=false`) so neither Klassy windows nor Plasma popups exhibit corner bleed.
- **Plasma Popups & Qt Context Menus:** `16px` radius (`dialogs/background.svg`, `MenuCornerRadius=16`) with a top-lit `1px` specular rim (`30%` white top edge tapering to `18%` sides/bottom in Dark Mode; `18%` top / `16%` sides in Light Mode).
- **Floating Dock:** `18px` radius (`Smoked Glass Dock/settings.json`) with a `1px` perimeter hairline (`18%` white dark / `14%` slate light).
- **Sliders, Switches & Tab Close Targets:** Full pill (`999px`) tracks and circular `16px` / `18px` thumbs and close discs.

### Named Rules
**The Concentric Glass Rule.** Keep popup SVG radius (`16px`) within `2px` of KWin's blur radius (`14px`) and disable `DynamicCorners` / `UseDeclaredCornerRadius` so blurred backdrops clip cleanly behind rounded glass cards without square corner triangles.

## Components

### Adaptive Top Menu Bar
A 28px full-width system bar that disappears into the wallpaper on the desktop and becomes a tactile frosted plane the instant an app maximizes.
- **States:** Desktop Dark (`0%` background, no blur box, no border, `0 1px 4px` text shadow); Desktop Light (`68%` `#f8fafc` frosted mist, `1px` `10%` slate bottom edge); Maximized / Touching Dark (`78%` `#242d3d`, `1px` `22%` white bottom edge, `0 2px 6px` shadow); Maximized / Touching Light (`82%` `#dce4ef`, `1px` `18%` slate bottom edge, `0 2px 6px` shadow). Transitions over `220ms`.
- **Custom Status Glyphs:** Monochrome WhiteSur overrides swap wired LAN to an SF-style globe (auto-switching to live signal bars on Wi-Fi) and replace the Brightness lightbulb with a Half-Contrast circle (`◑`) signaling Brightness, Night Light, and Dark Mode.

### Floating Dock
A centered frosted glass pill (`18px` radius, `54%` dark / `66%` light) that auto-dodges windows and omits square hover highlights (`fill-opacity="0"` in `widgets/tasks.svg`) so end icons never clash with the curved dock shell.
- **Running Indicators:** Single `4px` (`r=2`) centered dot below running apps (`95%` white focused / `55%` slate open / `28%` minimized / `#fbbf24` attention / `#38bdf8` progress; inverted to `#0f172a` / `#334155` in Light Mode).

### Plasma Popover Cards
Unified `16px` rounded frosted glass cards (`dialogs/background.svg`, `14px` internal padding, `66%` dark / `80%` light) shared by Brightness & Color, Volume, Network, Notifications, Calendar, and notification toasts.
- **Header & Footer (`widgets/plasmoidheading.svg`):** Transparent surface separated only by a `1px` hairline (`9%` white dark / `9%` slate light) instead of Breeze's opaque header slab.
- **List Row Hover (`widgets/listitem.svg`):** Transparent at rest; `10px` rounded translucent pill (`7%` white + `11%` rim dark; `6%` slate + `10%` rim light) on hover, stepping to `Focus Cyan` / `Focus Sky` tint when pressed.

### Glass Pill Sliders (`widgets/slider.svg`)
Used natively on Brightness and Volume controls across every Plasma popover.
- **Anatomy:** `8px` tall full-pill track (`13%` white dark / `14%` slate light), solid `#38bdf8` (dark) or `#0284c7` (light) progress fill, and a `16x16` crisp white circular thumb with drop shadow.
- **States:** Default subtle border; hover `1.6px` accent ring; keyboard focus `2px` accent outline; disabled `50%` opacity.

### High-Contrast Pill Switches (`widgets/switch.svg`)
Used natively for `Dark Mode`, `Suspend`, `Do not disturb`, `Raise maximum volume`, and Network toggles.
- **Anatomy:** Continuous `38x20` full-pill track (`16%` white dark / `16%` slate light OFF; solid `#38bdf8` dark / `#0284c7` light ON) with a `15px` circular thumb (`#cbd5e1` OFF / `#ffffff` ON in Dark Mode; `#ffffff` in Light Mode).
- **States:** Hover adds a `1.4px` accent halo; pressed tightens the thumb slightly (`r=7.2`); focus shows a `1.8px` outer accent ring.

### Translucent Glass Buttons (`widgets/button.svg`)
Used on popup actions (`Configure...`, `Test...`) and flat icon toolbuttons.
- **Anatomy:** `9px` radius, `6px 10px` padding (`5px 7px` on flat toolbuttons), `8%` white fill + `16%` rim (dark) or `6%` slate fill + `14%` rim (light).
- **States:** Hover lifts fill to `14%` white / `10%` slate with a `50-55%` accent border; pressed tints fill to `24%` `#38bdf8` / `18%` `#0284c7`; focus renders a `2px` accent ring.

### Klassy Window Controls (`Smoked_Glass.klpw`)
Minimal right-only window actions (`ButtonsOnLeft=` empty, `ButtonsOnRight=IAX`) using `CairnDynamic` icons and `IntegratedRoundedRectangle` shape.
- **States:** Monochrome titlebar text color at rest; hovering lights up Amber (`#f59e0b`) for Minimize, Emerald (`#22c55e`) for Maximize, and Red (`#ef4444`) for Close, simultaneously tinting the active window outline (`ColorizeWindowOutlineWithButton=true`).

### Konsole Smoked Glass Tabs (`smoked-glass-tabs.css`)
Unified top tab strip locked to Dark Smoked Glass with right-side always-visible `18x18` circular close buttons (`tab-close.svg`, `tab-close-hover.svg`, `tab-close-pressed.svg`).
- **States:** Inactive tab (`44%` `#0f141d`, `#94a3b8` text, `7%` rim); hover (`66%` `#1e293b`, `#e2e8f0` text, `14%` rim); active tab (`90%` `#1e293b`, `#f8fafc` semibold text, `34%` `#38bdf8` border + `2px` `#38bdf8` bottom accent bar).

## Do's and Don'ts

### Do:
- **Do** keep `OpaqueInactiveWindows=false` in `darklyrc` and layer opacities from `48%` sidebars up to `72%` content views so stacked windows keep real depth.
- **Do** keep `RefractionRGBFringing=0.0` and `RefractionEdgeSize=6` so optical refraction stays confined to the outer bezel with zero text distortion.
- **Do** switch themes live via Panel Colorizer's D-Bus API (`luisbocanegra.panel.colorizer.*`) so Dark and Light transitions finish in ~300ms with zero `plasmashell` restart.
- **Do** keep `[AdaptiveTransparency] enabled=false` in both Plasma themes so popups remain blurred even over maximized apps.
- **Do** customize native Plasma popups strictly through Desktop Theme SVGs (`dialogs/background.svg`, `widgets/*.svg`) so updates never break applets.
- **Do** give the maximized top menu bar tonal lift (`#242d3d` dark / `#dce4ef` light), a `1px` bottom hairline, and its `6px` downward shadow to prevent tab misclicks.

### Don't:
- **Don't** set `WindowClasses=plasmashell` when `BlurNonMatching=true`, because it suppresses KWin blur behind Plasma popups completely.
- **Don't** leave the Light Mode desktop top bar at `0%` transparency, because black Light Mode icons and text vanish over dark wallpaper skies.
- **Don't** add QML Control Center forks, custom applets, or fake Apple logos; keep system controls 100% native KDE Plasma.
- **Don't** enable hover background boxes in `widgets/tasks.svg`, because rectangular hover pills clash with the floating dock's `18px` end corners.
- **Don't** switch Konsole into a light color scheme; keep it locked to `SmokedGlass` for predictable contrast in both desktop modes.
- **Don't** raise `dialogs/background.svg` radius far past KWin's `TopCornerRadius` (`14px`), or blur corners will poke outside rounded popup cards.
