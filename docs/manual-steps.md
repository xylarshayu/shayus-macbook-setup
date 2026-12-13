# Manual steps

Things no script can do: permissions macOS only grants from a click, sign-ins, and a few settings that are safer set by hand. In order.

## 1. Before any script

- [ ] **Setup assistant.** Language English (India), region India. Turn on FileVault when offered. Region India is why the keyboard starts as ABC India, which the next step fixes.
- [ ] **Name the Mac.** System Settings > General > About > Name. The shell banner shows this name.
- [ ] **Keyboard layout.** System Settings > Keyboard > Text Input > Edit. Add English > ABC Extended, then remove ABC India. The key left of 1 now types backtick and tilde. [Details](01-keyboard-and-input.md#input-source-abc-extended-instead-of-abc-india)
- [ ] **Command Line Tools.** Run `xcode-select --install` in Terminal and accept the installer window. This provides git.
- [ ] **Clone this repository**, then `cp local.conf.example local.conf` and set the two names.

## 2. After the built-in settings

- [ ] **Clipboard history.** Press Cmd+Space, then Cmd+4. If it asks to turn clipboard history on, accept. Copy something and check it is listed. Then check the retention says 7 days in System Settings > Spotlight. [Details](02-clipboard-and-screenshots.md)
- [ ] **Screenshot test.** Press Cmd+Shift+4, drag, then paste somewhere. No file should appear on the desktop.
- [ ] **Finder Quick Actions.** Right-click any file > Quick Actions > Customise. Tick Copy Path and Open in Zed.
- [ ] **Dock contents.** Drag out every app you do not want kept. This Mac keeps only System Settings, Ghostty and T3 Code. T3 Code is an optional extension, so keep it only where you install it.
- [ ] **Log out and back in once** if you set the dark appearance or icon style by script. They show fully only after that.
- [ ] **Safari Develop menu.** Safari > Settings > Advanced > Show features for web developers.

## 3. Homebrew and apps

- [ ] **Install Homebrew.** Follow https://brew.sh. It asks for the administrator password once. On a company Mac, check policy first.
- [ ] **Install the apps**: `./apply.sh apps` or `brew bundle --file Brewfile`.
- [ ] **Ghostty.** Open it once. Allow automatic updates when asked.
- [ ] **Watermark image (optional).** Copy your image to `~/.config/xylar-shell/backgrounds/shayu-outline.png` before `./apply.sh terminal` if you want the corner watermark.
- [ ] **Xcode (optional).** From the App Store.

## 4. Vorssaint

- [ ] **Open Vorssaint** and go through its welcome screens.
- [ ] **Accessibility.** System Settings > Privacy & Security > Accessibility, switch Vorssaint on.
- [ ] **Screen & System Audio Recording.** Same place, switch Vorssaint on. Needed for window previews.
- [ ] **Settings.** Quit Vorssaint, run `./apply.sh vorssaint power`, open it again. The script does not switch on closed-lid support: that is the next step. Or import a backup made on the old Mac. [Details](10-vorssaint.md#setting-it-up-on-another-mac)
- [ ] **Closed-lid support (personal Macs).** Vorssaint > Settings > Keep Awake > Closed-lid support. It asks for the administrator password to install its sudoers rule. Read the [security notes](08-power-and-sleep.md#security-notes) first.

## 5. Sign-ins and identities

- [ ] **GitHub.** `gh auth login`.
- [ ] **Git identity.** Copy `files/git/gitconfig.example` into `~/.gitconfig`, change the folder names, and create one small identity file per folder. Until you do, git refuses to commit, which is the point.
- [ ] **App Store, cloud command line tools, chat apps.** Sign in to each as you first need it.

## 6. Language runtimes

- [ ] **Node.** `fnm install 24 && fnm default 24`.
- [ ] **Python.** `uv python install 3.14 --default`.
- [ ] **Rust.** `rustup toolchain install stable`.

## 7. Looks

- [ ] **Wallpaper and screen saver.** Open Aerial, pick a video, set it as wallpaper and screen saver.
- [ ] **Prompt label.** Check the name at the start of the prompt is the one from `local.conf`.

## 8. Check

- [ ] `./verify.sh`. Anything marked DIFF links back to its page through the section name.

## Permissions at a glance

| App | Permission | Why |
|---|---|---|
| Vorssaint | Accessibility | Switch and move windows |
| Vorssaint | Screen & System Audio Recording | Draw window previews |
| Vorssaint | Administrator password, once | Only for closed-lid support |
| Discord (personal) | Screen & System Audio Recording | Share a screen in a call |
| Homebrew | Administrator password, once | Create `/opt/homebrew` |

macOS does not let a script read or grant these, so they are inferred from what each app asks for, not read from the Mac.
