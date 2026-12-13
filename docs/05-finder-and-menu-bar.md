# Finder and menu bar

Finder behaviour, the two right-click additions, and what shows in the menu bar.

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [Search looks in the current folder](#search-looks-in-the-current-folder) | Search the Current Folder | built-in setting |
| [Bin empties itself after 30 days](#bin-empties-itself-after-30-days) | On | built-in setting |
| [No Recent Tags in the sidebar](#no-recent-tags-in-the-sidebar) | Hidden | built-in setting |
| [Quick Action: Copy Path](#quick-action-copy-path) | Installed in ~/Library/Services | built-in setting |
| [Quick Action: Open in Zed](#quick-action-open-in-zed) | Installed in ~/Library/Services | third-party app, check policy first |
| [Desktop icon size](#desktop-icon-size) | 32 (the default is 64) | built-in setting |
| [Battery percentage in the menu bar](#battery-percentage-in-the-menu-bar) | On | built-in setting |
| [Spotlight icon hidden from the menu bar](#spotlight-icon-hidden-from-the-menu-bar) | Hidden | built-in setting |
| [Bluetooth in the menu bar](#bluetooth-in-the-menu-bar) | Shown | built-in setting |

Apply this page: `./apply.sh finder`. Check it: `./verify.sh finder`.

Where a command says `-currentHost`, the value is stored for this one Mac, not for the user account in general.

## Settings

### Search looks in the current folder

Typing in a Finder window's search box searches the folder you are in, not the whole Mac.

- **On this Mac:** Search the Current Folder
- **By script:** `./apply.sh finder` runs:
  ```sh
  defaults write com.apple.finder FXDefaultSearchScope -string SCcf
  ```
  Shows after Finder restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** Finder > Settings > Advanced > When performing a search > Search the Current Folder.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Bin empties itself after 30 days

Items left in the Bin (Trash) for 30 days are deleted automatically.

- **On this Mac:** On
- **By script:** `./apply.sh finder` runs:
  ```sh
  defaults write com.apple.finder FXRemoveOldTrashItems -bool true
  ```
  Shows after Finder restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** Finder > Settings > Advanced > Remove items from the Bin after 30 days, tick.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### No Recent Tags in the sidebar

Hides the coloured tag list at the bottom of the Finder sidebar.

- **On this Mac:** Hidden
- **By script:** `./apply.sh finder` runs:
  ```sh
  defaults write com.apple.finder ShowRecentTags -bool false
  ```
  Shows after Finder restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** Finder > Settings > Sidebar > Recent Tags, untick.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Quick Action: Copy Path

Adds Copy Path to the right-click menu in Finder. It puts the full path of the selected files on the clipboard, one per line.

- **On this Mac:** Installed in ~/Library/Services
- **By script:** `./apply.sh finder` copies `files/services/Copy Path.workflow` to `~/Library/Services`.
- **By hand:** Open Automator > New > Quick Action. Workflow receives files or folders in Finder. Add Run Shell Script, shell /bin/zsh, pass input as arguments, with the one-line script shown on this page. Save as Copy Path.
- **Basis:** FACT, read from this Mac.
- **Why:** The request, word for word: In finder I want an 'Open with Zed/VsCode' and 'Copy path' option.
- **Work profile:** built-in setting.

### Quick Action: Open in Zed

Adds Open in Zed to the right-click menu in Finder for files and folders.

- **On this Mac:** Installed in ~/Library/Services
- **By script:** `./apply.sh finder` copies `files/services/Open in Zed.workflow` to `~/Library/Services`. Needs Zed installed.
- **By hand:** Same as Copy Path, with the script `open -a Zed "$@"`. Save as Open in Zed.
- **Basis:** FACT, read from this Mac.
- **Why:** Same request as Copy Path. The VS Code half was not built because VS Code is not installed.
- **Work profile:** third-party app, check policy first.

### Desktop icon size

Size of icons on the desktop, if they were shown.

- **On this Mac:** 32 (the default is 64)
- **By script:** Not scripted. `verify.sh` reads the value.
- **By hand:** Click the desktop, then View > Show View Options > Icon size.
- **Basis:** FACT, read from this Mac.
- **Note:** Has no visible effect while desktop icons are hidden.
- **Work profile:** built-in setting.

### Battery percentage in the menu bar

Shows the charge as a number next to the battery icon.

- **On this Mac:** On
- **By script:** `./apply.sh finder` runs:
  ```sh
  defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true
  ```
  Shows after ControlCenter restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** System Settings > Menu Bar (Control Centre before macOS 26) > Battery > Show Percentage, switch on.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Spotlight icon hidden from the menu bar

Removes the magnifying glass. Spotlight still opens with Cmd+Space.

- **On this Mac:** Hidden
- **By script:** `./apply.sh finder` runs:
  ```sh
  defaults -currentHost write com.apple.Spotlight MenuItemHidden -bool true
  ```
  Shows after ControlCenter restarts. `apply.sh` offers to do that and never does it unasked.
- **By hand:** System Settings > Menu Bar > Spotlight > Don't Show in Menu Bar.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Bluetooth in the menu bar

Keeps the Bluetooth icon in the menu bar.

- **On this Mac:** Shown
- **By script:** not written by `apply.sh`. `verify.sh` reads `com.apple.controlcenter Bluetooth` (expects `2`).
- **By hand:** System Settings > Menu Bar > Bluetooth > Show in Menu Bar.
- **Basis:** INFERENCE. The stored number is a fact. That it means shown in the menu bar is inferred from a second key that lists Bluetooth as visible.
- **Work profile:** built-in setting.

## The Copy Path script

The Quick Action runs this in `/bin/zsh` with the selected files as arguments:

```sh
printf '%s\n' "$@" | perl -pe 'chomp if eof' | pbcopy
```

One path per line, with no newline after the last one, so a single path pastes cleanly.

macOS already has a version of this: hold Option while the right-click menu is open and Copy becomes Copy as Pathname (or press Cmd+Option+C). The Quick Action puts it in the menu without holding a key.

## Making the Quick Actions show up

After the files are in `~/Library/Services`, right-click any file in Finder, choose Quick Actions > Customise, and tick Copy Path and Open in Zed. On this Mac they appear under Quick Actions in the right-click menu.

## Left at the macOS default

- **Hidden files:** not shown (Cmd+Shift+. toggles them).
- **File extensions:** shown only where macOS shows them.
- **Path bar and status bar:** off.
- **New Finder windows:** open Recents.
- **Clock:** weekday and time. Date shown when there is room.
- **Siri icon in the menu bar:** hidden.
