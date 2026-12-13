# Vorssaint

Vorssaint is one menu bar app with many small modules. This setup uses 16 of them: a window switcher, Dock previews, window layout shortcuts, a panel around the camera notch with ten features, a cleaning mode, and keeping the Mac awake (that last part is on the [power page](08-power-and-sleep.md)).

Every value below lives in one preferences domain, `com.vorssaint.utils`. Recorded from Vorssaint 3.4.5.

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [Window switcher](#window-switcher) | On, normal preview size | third-party app, check policy first |
| [Dock previews](#dock-previews) | On | third-party app, check policy first |
| [Window layout shortcuts](#window-layout-shortcuts) | On | third-party app, check policy first |
| [Shortcuts left at Vorssaint's own defaults](#shortcuts-left-at-vorssaints-own-defaults) | App defaults | third-party app, check policy first |
| [Dynamic Island around the notch](#dynamic-island-around-the-notch) | On, size spacious, with the translucent liquid glass look off | third-party app, check policy first |
| [Dynamic Island features](#dynamic-island-features) | All ten on. Agents and Mascot off. | third-party app, check policy first |
| [Dynamic Island hidden controls](#dynamic-island-hidden-controls) | Both hidden | third-party app, check policy first |
| [Cleaning mode available](#cleaning-mode-available) | Module on | third-party app, check policy first |
| [Vorssaint clipboard module off](#vorssaint-clipboard-module-off) | Off | third-party app, check policy first |
| [Opens at login](#opens-at-login) | On | third-party app, check policy first |
| [Every other Vorssaint module off](#every-other-vorssaint-module-off) | Off | third-party app, check policy first |

Apply this page: `./apply.sh vorssaint`. Check it: `./verify.sh vorssaint`.

## Settings

### Window switcher

A switcher that shows every window with a preview, including several windows of one app. macOS's own Cmd+Tab is left as it is.

- **On this Mac:** On, normal preview size
- **By script:** `./apply.sh vorssaint` runs:
  ```sh
  defaults write com.vorssaint.utils featureAvailable.switcher -bool true
  defaults write com.vorssaint.utils switcherEnabled -bool true
  defaults write com.vorssaint.utils switcherPreviewSize -string normal
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Modules, enable Window switcher.
- **Basis:** FACT, read from this Mac.
- **Security:** Needs Accessibility and Screen Recording permission.
- **Work profile:** third-party app, check policy first.

### Dock previews

Hovering over a Dock icon shows small live previews of that app's windows. Click one to bring it forward.

- **On this Mac:** On
- **By script:** `./apply.sh vorssaint` runs:
  ```sh
  defaults write com.vorssaint.utils featureAvailable.dockPreview -bool true
  defaults write com.vorssaint.utils dockPreviewEnabled -bool true
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Modules, enable Dock Preview.
- **Basis:** FACT, read from this Mac.
- **Security:** Needs Accessibility and Screen Recording permission.
- **Work profile:** third-party app, check policy first.

### Window layout shortcuts

Keyboard shortcuts that move the front window: left half, right half, top, bottom, maximise, restore.

- **On this Mac:** On
- **By script:** `./apply.sh vorssaint` runs:
  ```sh
  defaults write com.vorssaint.utils featureAvailable.windowLayout -bool true
  defaults write com.vorssaint.utils windowLayoutShortcutsEnabled -bool true
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Modules, enable Window layout.
- **Basis:** FACT, read from this Mac.
- **Security:** Needs Accessibility permission.
- **Work profile:** third-party app, check policy first.

### Shortcuts left at Vorssaint's own defaults

No shortcut is stored in the settings, so the app's defaults apply: Control+Option+arrow keys for halves, Control+Option+Return to maximise, Control+Option+R to restore, 200 ms hover before Dock previews. Dragging to a screen edge does not snap, and Cmd+Tab is not replaced.

- **On this Mac:** App defaults
- **By script:** Nothing to set.
- **By hand:** Nothing to do. Check them in Vorssaint > Settings.
- **Basis:** INFERENCE. Taken from the setup notes of the day it was installed, not read from the app.
- **Work profile:** third-party app, check policy first.

### Dynamic Island around the notch

Turns the camera notch into a small live panel (media, timers and so on).

- **On this Mac:** On, size spacious, with the translucent liquid glass look off
- **By script:** `./apply.sh vorssaint` runs:
  ```sh
  defaults write com.vorssaint.utils featureAvailable.notch -bool true
  defaults write com.vorssaint.utils notchEnabled -bool true
  defaults write com.vorssaint.utils notchSize -string spacious
  defaults write com.vorssaint.utils notchLiquidGlassEnabled -bool false
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Dynamic Island.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Dynamic Island features

What the notch panel may show: accessories, calendar, downloads, gestures, live equaliser, lyrics, notifications, play queue, timer, watch.

- **On this Mac:** All ten on. Agents and Mascot off.
- **By script:** `./apply.sh vorssaint` runs:
  the 21 `defaults write` commands for this row group in `settings/defaults.tsv` (one per module).
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Dynamic Island, tick each feature.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Dynamic Island hidden controls

Two controls are hidden from the notch panel: keyboard backlight and scratchpad.

- **On this Mac:** Both hidden
- **By script:** `./apply.sh vorssaint` runs:
  ```sh
  defaults write com.vorssaint.utils notchKeyboardLightControlHidden -bool true
  defaults write com.vorssaint.utils notchScratchpadControlHidden -bool true
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Dynamic Island > Controls.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Cleaning mode available

Locks the keyboard and trackpad for a moment so you can wipe them.

- **On this Mac:** Module on
- **By script:** `./apply.sh vorssaint` runs:
  ```sh
  defaults write com.vorssaint.utils featureAvailable.cleaningMode -bool true
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Modules, enable Cleaning mode.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Vorssaint clipboard module off

Vorssaint has its own clipboard history. It is off because the built-in macOS one is used.

- **On this Mac:** Off
- **By script:** `./apply.sh vorssaint` runs:
  ```sh
  defaults write com.vorssaint.utils featureAvailable.clipboardHistory -bool false
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Modules, leave Clipboard history off.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Opens at login

Vorssaint starts with the Mac.

- **On this Mac:** On
- **By script:** `./apply.sh vorssaint` runs:
  ```sh
  defaults write com.vorssaint.utils launchAtLoginWanted -bool true
  ```
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > General > Launch at login.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Every other Vorssaint module off

Vorssaint ships about 75 modules. The 58 not listed above are off, among them its screenshot tool, shelf, scroll changes, mouse tweaks, system monitors and audio mixer.

- **On this Mac:** Off
- **By script:** `./apply.sh vorssaint` runs:
  the 58 `defaults write` commands for this row group in `settings/defaults.tsv` (one per module).
  Vorssaint must be quit first. `apply.sh` skips these while it is running.
- **By hand:** Vorssaint > Settings > Modules, leave everything else off.
- **Basis:** FACT, read from this Mac.
- **Why:** 16 modules are on: the switcher, Dock previews, window shortcuts, the notch panel with its ten features, cleaning mode and keep-awake. Everything else stays off.
- **Work profile:** third-party app, check policy first.

## Setting it up on another Mac

1. Install it: `brew install --cask vorssaint`.
2. Open it and grant what it asks for in System Settings > Privacy & Security: **Accessibility** (to move and switch windows) and **Screen & System Audio Recording** (to draw window previews).
3. Bring the settings across, one of two ways:
   - **The app's own backup (recommended):** on the source Mac, Vorssaint > Settings > Advanced > Backup > Export, or `Vorssaint --export-settings FILE` from a terminal. On the new Mac quit Vorssaint, then import the file the same way (`--import-settings FILE`). The backup leaves out scratchpad notes, clipboard history, shelf items and system permissions.
   - **This repository:** quit Vorssaint, then run `./apply.sh vorssaint power`. It writes the values listed here with `defaults write`. `apply.sh` refuses to write while Vorssaint is running, because the app would overwrite the change when it next saves.
4. Start Vorssaint again and run `./verify.sh vorssaint`.

The `defaults write` route has not been tested on a second Mac. The values are exact, but whether the app accepts them without its own import step is an inference.

## Security notes

- **Accessibility permission** lets an app read and control other apps' windows and send keystrokes. **Screen Recording permission** lets it see everything on screen. Vorssaint needs both for the switcher and previews.
- The keep-awake and closed-lid parts carry their own weight: see the [power page](08-power-and-sleep.md).
- On a company Mac, ask before installing. See [profiles/work.md](../profiles/work.md).
