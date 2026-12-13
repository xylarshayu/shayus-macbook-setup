# The short version

The part of this setup that makes any Mac feel right in about ten minutes: someone else's MacBook, a loaner, a fresh user account. Chosen from what is on my Mac, nothing extra.

Built-in settings only. No apps installed, no sudo, nothing personal.

```sh
./minimal/apply.sh --dry-run   # see what would change
./minimal/apply.sh             # apply
./minimal/verify.sh            # check
```

Afterwards the script offers to restart the Dock, Finder and Control Centre so the changes show. It never restarts them unasked.

## What is in it (18 settings)

| Setting | Value | Set by |
|---|---|---|
| [Input source: ABC Extended instead of ABC India](../docs/01-keyboard-and-input.md#input-source-abc-extended-instead-of-abc-india) | ABC Extended is the only keyboard layout. ABC India was removed. | hand |
| [No key remapping](../docs/01-keyboard-and-input.md#no-key-remapping) | None in use. | hand |
| [Key repeat rate](../docs/01-keyboard-and-input.md#key-repeat-rate) | 2, the fastest setting on the slider | script |
| [Delay until repeat](../docs/01-keyboard-and-input.md#delay-until-repeat) | 15, the shortest setting on the slider | script |
| [Keyboard navigation](../docs/01-keyboard-and-input.md#keyboard-navigation) | On | script |
| [Screenshots go to the clipboard](../docs/02-clipboard-and-screenshots.md#screenshots-go-to-the-clipboard) | Destination: Clipboard | script |
| [Clipboard history](../docs/02-clipboard-and-screenshots.md#clipboard-history) | On | script |
| [Clipboard history kept for 7 days](../docs/02-clipboard-and-screenshots.md#clipboard-history-kept-for-7-days) | 604800 seconds, which is 7 days. The choices are 30 minutes, 8 hours and 7 days. | script |
| [Tap to click](../docs/03-trackpad-and-mouse.md#tap-to-click) | On | script |
| [Tracking speed](../docs/03-trackpad-and-mouse.md#tracking-speed) | 1.5 (the slider runs from 0 to 3) | script |
| [Force Click and haptic feedback](../docs/03-trackpad-and-mouse.md#force-click-and-haptic-feedback) | Off | script |
| [Dark appearance](../docs/04-windows-and-dock.md#dark-appearance) | Dark | script |
| [Dock hides itself](../docs/04-windows-and-dock.md#dock-hides-itself) | On | script |
| [No recent apps in the Dock](../docs/04-windows-and-dock.md#no-recent-apps-in-the-dock) | Show suggested and recent apps: off | script |
| [Clicking the wallpaper does not hide windows](../docs/04-windows-and-dock.md#clicking-the-wallpaper-does-not-hide-windows) | Only in Stage Manager | script |
| [Search looks in the current folder](../docs/05-finder-and-menu-bar.md#search-looks-in-the-current-folder) | Search the Current Folder | script |
| [Quick Action: Copy Path](../docs/05-finder-and-menu-bar.md#quick-action-copy-path) | Installed in ~/Library/Services | script |
| [Battery percentage in the menu bar](../docs/05-finder-and-menu-bar.md#battery-percentage-in-the-menu-bar) | On | script |

## The one step by hand

The keyboard layout, which is what fixes the tilde key: System Settings > Keyboard > Text Input > Edit. Add English > ABC Extended, then remove ABC India.

## Undoing it

Every setting here is an ordinary System Settings switch. Each row links to the page that says where the switch is.
