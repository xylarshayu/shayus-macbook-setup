# Windows, Dock and appearance

How windows, the Dock and the overall look behave. The window switcher, Dock previews and window shortcuts come from Vorssaint and have [their own page](10-vorssaint.md).

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [Dark appearance](#dark-appearance) | Dark | built-in setting |
| [Icon and widget style](#icon-and-widget-style) | Clear, dark | built-in setting |
| [Double-click a title bar to fill the screen](#double-click-a-title-bar-to-fill-the-screen) | Fill | built-in setting |
| [Dock hides itself](#dock-hides-itself) | On | built-in setting |
| [Dock icon size and magnification](#dock-icon-size-and-magnification) | Size 41, magnification on, magnified size 95 | built-in setting |
| [Minimise with the scale effect](#minimise-with-the-scale-effect) | Scale Effect | built-in setting |
| [No bounce when an app opens](#no-bounce-when-an-app-opens) | Animate opening applications: off | built-in setting |
| [No recent apps in the Dock](#no-recent-apps-in-the-dock) | Show suggested and recent apps: off | built-in setting |
| [Mission Control groups windows by app](#mission-control-groups-windows-by-app) | On | built-in setting |
| [Apps kept in the Dock](#apps-kept-in-the-dock) | System Settings, Ghostty, T3 Code. Everything else was removed. | built-in setting |
| [Clicking the wallpaper does not hide windows](#clicking-the-wallpaper-does-not-hide-windows) | Only in Stage Manager | built-in setting |
| [No gaps between tiled windows](#no-gaps-between-tiled-windows) | Tiled windows have margins: off | built-in setting |
| [Desktop icons hidden](#desktop-icons-hidden) | Hidden | built-in setting |

Apply this page: `./apply.sh windows`. Check it: `./verify.sh windows`.

## Settings

### Dark appearance

Dark windows, menus and Dock at all times, not switching with the time of day.

- **On this Mac:** Dark
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write -g AppleInterfaceStyle -string Dark
  ```
- **By hand:** System Settings > Appearance > Appearance > Dark.
- **Basis:** FACT, read from this Mac.
- **Note:** Set from a script it shows fully only after logging out and in. By hand it is instant.
- **Work profile:** built-in setting.

### Icon and widget style

How app icons and widgets are drawn.

- **On this Mac:** Clear, dark
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write -g AppleIconAppearanceTheme -string ClearDark
  ```
- **By hand:** System Settings > Appearance > Icon & widget style > Clear, with the dark variant.
- **Basis:** FACT, read from this Mac.
- **Note:** Set from a script it shows after logging out and in.
- **Work profile:** built-in setting.

### Double-click a title bar to fill the screen

Double-clicking a window's title bar makes the window fill the screen (not full-screen mode, and not minimise).

- **On this Mac:** Fill
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write -g AppleActionOnDoubleClick -string Fill
  defaults write -g AppleMiniaturizeOnDoubleClick -bool false
  ```
- **By hand:** System Settings > Desktop & Dock > Double-click a window's title bar to > Fill.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Dock hides itself

The Dock stays off screen until the pointer reaches the bottom edge.

- **On this Mac:** On
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.dock autohide -bool true
  ```
  Shows after Dock restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** System Settings > Desktop & Dock > Automatically hide and show the Dock, switch on.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Dock icon size and magnification

Small icons that grow under the pointer.

- **On this Mac:** Size 41, magnification on, magnified size 95
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.dock tilesize -float 41
  defaults write com.apple.dock magnification -bool true
  defaults write com.apple.dock largesize -float 95
  ```
  Shows after Dock restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** System Settings > Desktop & Dock > Size (near the small end, about a fifth along) and Magnification (about two thirds along).
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Minimise with the scale effect

The animation used when a window is minimised.

- **On this Mac:** Scale Effect
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.dock mineffect -string scale
  ```
  Shows after Dock restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** System Settings > Desktop & Dock > Minimise windows using > Scale Effect.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### No bounce when an app opens

Stops Dock icons bouncing while an app starts.

- **On this Mac:** Animate opening applications: off
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.dock launchanim -bool false
  ```
  Shows after Dock restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** System Settings > Desktop & Dock > Animate opening applications, switch off.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### No recent apps in the Dock

Removes the extra Dock section that fills with recently used apps.

- **On this Mac:** Show suggested and recent apps: off
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.dock show-recents -bool false
  ```
  Shows after Dock restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** System Settings > Desktop & Dock > Show suggested and recent apps in Dock, switch off.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Mission Control groups windows by app

In Mission Control (swipe up with three fingers) windows of the same app sit together.

- **On this Mac:** On
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.dock expose-group-apps -bool true
  ```
  Shows after Dock restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** System Settings > Desktop & Dock > Mission Control > Group windows by application, switch on.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Apps kept in the Dock

Which apps stay in the Dock when they are not running.

- **On this Mac:** System Settings, Ghostty, T3 Code. Everything else was removed.
- **By script:** Not scripted. `verify.sh` prints the current list for information.
- **By hand:** Drag an app out of the Dock until Remove appears. Drag an app in from Applications to keep it.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Clicking the wallpaper does not hide windows

By default a click on empty desktop pushes all windows aside. Here that only happens in Stage Manager, the macOS mode that keeps one app in the middle and parks the others at the side. Stage Manager is off, so a stray click does nothing.

- **On this Mac:** Only in Stage Manager
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
  ```
- **By hand:** System Settings > Desktop & Dock > Desktop & Stage Manager > Click wallpaper to reveal desktop > Only in Stage Manager.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### No gaps between tiled windows

Windows snapped side by side touch each other and the screen edge, with no margin.

- **On this Mac:** Tiled windows have margins: off
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false
  ```
- **By hand:** System Settings > Desktop & Dock > Windows > Tiled windows have margins, switch off.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Desktop icons hidden

Files on the desktop are not drawn over the wallpaper. They are still in the Desktop folder.

- **On this Mac:** Hidden
- **By script:** `./apply.sh windows` runs:
  ```sh
  defaults write com.apple.WindowManager StandardHideDesktopIcons -bool true
  defaults write com.apple.WindowManager HideDesktop -bool true
  ```
- **By hand:** System Settings > Desktop & Dock > Desktop & Stage Manager > Show Items > On Desktop, untick.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

## Left at the macOS default

- **Stage Manager:** off.
- **Widgets on the desktop:** shown.
- **Hot corners:** only bottom-right, which opens Quick Note. That is what macOS ships.
- **Dock position:** bottom.
- **Window tiling by dragging to an edge, and by holding Option:** macOS defaults.
