# Everything else

Settings that fit nowhere else, and a list of things that are deliberately not recorded here.

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [Language and region](#language-and-region) | English (India), region India | built-in setting |
| [AirDrop receiving off](#airdrop-receiving-off) | Off | built-in setting |
| [Video wallpaper and screen saver from Aerial](#video-wallpaper-and-screen-saver-from-aerial) | Aerial is the wallpaper and screen saver provider | third-party app, check policy first |
| [Safari Develop menu](#safari-develop-menu) | On | built-in setting |
| [Safari: Allow JavaScript from Apple Events](#safari-allow-javascript-from-apple-events) | On | personal only, never on a work machine |

Apply this page: `./apply.sh other`. Check it: `./verify.sh other`.

## Settings

### Language and region

Interface language, date and number formats, and the default currency.

- **On this Mac:** English (India), region India
- **By script:** Not scripted. `verify.sh` checks it.
- **By hand:** Chosen in the setup assistant. Later: System Settings > General > Language & Region.
- **Basis:** FACT, read from this Mac.
- **Note:** India as the region is why a new Mac starts with the ABC India keyboard layout and the rupee key.
- **Work profile:** built-in setting.

### AirDrop receiving off

Nobody nearby can send files to this Mac.

- **On this Mac:** Off
- **By script:** `./apply.sh other` runs:
  ```sh
  defaults write com.apple.sharingd DiscoverableMode -string Off
  ```
- **By hand:** System Settings > General > AirDrop & Handoff > AirDrop > No One.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Video wallpaper and screen saver from Aerial

The desktop wallpaper and the lock screen use an Aerial video. The desktop copy is paused and silent, the lock screen one plays.

- **On this Mac:** Aerial is the wallpaper and screen saver provider
- **By script:** Not scripted: the video is picked in Aerial's own window. `verify.sh` checks the app is installed.
- **By hand:** Open Aerial, pick the video, set it as wallpaper and screen saver.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Safari Develop menu

Shows Safari's developer tools (Web Inspector and the Develop menu).

- **On this Mac:** On
- **By script:** Not scripted: Safari's settings are protected from other apps. `verify.sh` reads the value when it is allowed to.
- **By hand:** Safari > Settings > Advanced > Show features for web developers, tick.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Safari: Allow JavaScript from Apple Events

Lets other apps and scripts on the Mac run JavaScript inside Safari pages.

- **On this Mac:** On
- **By script:** Not scripted, on purpose.
- **By hand:** Safari > Settings > Developer > Allow JavaScript from Apple Events.
- **Basis:** FACT, read from this Mac.
- **Why:** Turned on for one automation task.
- **Security:** Any app allowed to control Safari can then read and change what is on a logged-in page. Leave it off unless a task needs it, and never on a work machine.
- **Work profile:** personal only, never on a work machine.

## Deliberately not recorded here

This repository is public, so these stay out of it. Set them by hand on each Mac:

- **The computer's name.** System Settings > General > About > Name.
- **Accounts and sign-ins:** Apple Account, App Store, GitHub, cloud providers, chat apps.
- **Network and sharing settings:** Wi-Fi networks, remote access, the firewall, VPN configuration.
- **Background jobs and scheduled scripts:** personal to one machine, so not part of a setup.
- **Siri and Apple Intelligence choices:** made in the setup assistant.
- **Software update settings:** left exactly as they are on this Mac.

## Left at the macOS default

- **Default browser:** Safari. No file type has been given a different default app.
- **Time Machine:** not set up.
- **Notifications and Focus:** not readable without extra permissions, so not recorded.
