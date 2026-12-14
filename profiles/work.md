# Work profile

For a company-managed Mac. This page informs. You decide, and your employer's policy decides.

Every item in this repository carries one of five tags:

| Tag | Meaning | What `./apply.sh --profile work` does |
|---|---|---|
| built-in setting | A macOS setting any user can change in System Settings. No software installed. | Applies it. |
| third-party app, check policy first | Software from outside Apple, or a setting inside such software. | Skips it unless you add `--third-party`. |
| needs admin rights | Needs an administrator password, or changes system-wide state. | Skips it unless you add `--admin`. Even then only the two `pmset` power settings are ever run, each after it says what it will run and asks. Everything else with this tag is checked, never set. |
| optional extension, your choice per Mac | Apps that are not part of the base setup: the Claude app and T3 Code. | Skips it unless you add `--extensions`. |
| personal only, never on a work machine | Chat, games, a mesh VPN client, a file sync tool, and the other AI tools signed in with personal accounts. | Always skips it. No flag turns it on. |

## The order to do it in

1. `./apply.sh --profile work --dry-run` to see what would change.
2. `./apply.sh --profile work` to apply the built-in settings. No installs, no sudo.
3. Do the by-hand steps in [docs/manual-steps.md](../docs/manual-steps.md), starting with the keyboard layout.
4. Read the security notes below, ask about the third-party list, then `./apply.sh --profile work --third-party` for what is approved.
5. `./verify.sh --profile work` to confirm.

If the company Mac blocks a setting (a management profile can lock most of them), `apply.sh` marks that row FAILED with a note that the write did not take effect, and `verify.sh` shows it as DIFF. Leave it.

## Things with security weight

Say these out loud when you ask for approval.

- **Clipboard history (built-in).** Keeps every copy, secrets included, for the retention period. This setup uses 7 days, the longest choice. On a work Mac consider 8 hours or 30 minutes, and read the notes on the [clipboard page](../docs/02-clipboard-and-screenshots.md). Whether password manager copies are excluded is not documented by Apple: test it.
- **Screenshots to the clipboard (built-in).** Screenshots then also sit in the clipboard history.
- **Vorssaint (third-party).** Needs Accessibility (can control other apps and send keystrokes) and Screen Recording (can see the whole screen). It is a broad tool with about 75 modules. This setup switches on 16 of them: the window switcher, Dock previews, window shortcuts, the notch panel with ten features, cleaning mode and keep-awake.
- **Keep-awake (third-party).** Holds the Mac awake while on power. This can conflict with an idle-lock or sleep policy.
- **Closed-lid support (needs admin rights).** Adds a file under `/etc/sudoers.d` that lets one user run `pmset disablesleep 1` and `pmset disablesleep 0` as root with no password, and disables system sleep. Editing sudoers on a managed Mac is very likely to be flagged. Do not do this without explicit approval.
- **Mouse jiggle (personal only).** Vorssaint has the option. It defeats idle locking. Not for a work machine.
- **Power settings (needs admin rights).** Never sleeping on power is set with `sudo pmset`. The employer's power policy wins.
- **Homebrew (third-party).** Installs software from a community repository into `/opt/homebrew`, owned by your user. Many companies have a rule about it.
- **Shell plugins (third-party).** fzf, zoxide, autosuggestions and the rest run inside every terminal. They read your command history. They do not send it anywhere.
- **Zed setting `trust_all_worktrees` (third-party).** Trusts every folder you open. Leave it out at work.
- **Zed telemetry (third-party).** The recorded settings leave crash diagnostics and usage metrics on, so Zed sends them to its maker. At work set both to false unless policy allows it.
- **Safari: Allow JavaScript from Apple Events (personal only).** Lets other apps script logged-in pages. Leave it off.
- **AI tools (optional extensions and personal only).** Claude and T3 Code are optional extensions: `--extensions` installs them. ChatGPT and codex are personal only. An AI tool sees the code and text you give it, so at work use only what the employer allows, signed in with a work account.

## Every setting and its tag

### Keyboard and input

| Setting | Tag | Set by |
|---|---|---|
| [Input source: ABC Extended instead of ABC India](../docs/01-keyboard-and-input.md#input-source-abc-extended-instead-of-abc-india) | built-in setting | hand |
| [No key remapping](../docs/01-keyboard-and-input.md#no-key-remapping) | built-in setting | hand |
| [Key repeat rate](../docs/01-keyboard-and-input.md#key-repeat-rate) | built-in setting | script |
| [Delay until repeat](../docs/01-keyboard-and-input.md#delay-until-repeat) | built-in setting | script |
| [Keyboard navigation](../docs/01-keyboard-and-input.md#keyboard-navigation) | built-in setting | script |
| [Capitalise words automatically](../docs/01-keyboard-and-input.md#capitalise-words-automatically) | built-in setting | script |
| [Full stop with double space](../docs/01-keyboard-and-input.md#full-stop-with-double-space) | built-in setting | script |
| [Shortcut for previous input source](../docs/01-keyboard-and-input.md#shortcut-for-previous-input-source) | built-in setting | hand |
| [Shortcut for next input source](../docs/01-keyboard-and-input.md#shortcut-for-next-input-source) | built-in setting | hand |
| [Emoji mix suggestions](../docs/01-keyboard-and-input.md#emoji-mix-suggestions) | built-in setting | hand |
| [Input menu in the menu bar](../docs/01-keyboard-and-input.md#input-menu-in-the-menu-bar) | built-in setting | hand |

### Clipboard and screenshots

| Setting | Tag | Set by |
|---|---|---|
| [Screenshots go to the clipboard](../docs/02-clipboard-and-screenshots.md#screenshots-go-to-the-clipboard) | built-in setting | script |
| [Clipboard history](../docs/02-clipboard-and-screenshots.md#clipboard-history) | built-in setting | script |
| [Clipboard history kept for 7 days](../docs/02-clipboard-and-screenshots.md#clipboard-history-kept-for-7-days) | built-in setting | script |

### Trackpad and mouse

| Setting | Tag | Set by |
|---|---|---|
| [Tap to click](../docs/03-trackpad-and-mouse.md#tap-to-click) | built-in setting | script |
| [Tracking speed](../docs/03-trackpad-and-mouse.md#tracking-speed) | built-in setting | script |
| [Force Click and haptic feedback](../docs/03-trackpad-and-mouse.md#force-click-and-haptic-feedback) | built-in setting | script |
| [Look up with a three-finger tap](../docs/03-trackpad-and-mouse.md#look-up-with-a-three-finger-tap) | built-in setting | script |
| [Click pressure](../docs/03-trackpad-and-mouse.md#click-pressure) | built-in setting | script |
| [Secondary click](../docs/03-trackpad-and-mouse.md#secondary-click) | built-in setting | script |
| [Tap and drag](../docs/03-trackpad-and-mouse.md#tap-and-drag) | built-in setting | script |
| [Mouse scroll speed](../docs/03-trackpad-and-mouse.md#mouse-scroll-speed) | built-in setting | script |
| [Double-click speed](../docs/03-trackpad-and-mouse.md#double-click-speed) | built-in setting | script |

### Windows, Dock and appearance

| Setting | Tag | Set by |
|---|---|---|
| [Dark appearance](../docs/04-windows-and-dock.md#dark-appearance) | built-in setting | script |
| [Icon and widget style](../docs/04-windows-and-dock.md#icon-and-widget-style) | built-in setting | script |
| [Double-click a title bar to fill the screen](../docs/04-windows-and-dock.md#double-click-a-title-bar-to-fill-the-screen) | built-in setting | script |
| [Dock hides itself](../docs/04-windows-and-dock.md#dock-hides-itself) | built-in setting | script |
| [Dock icon size and magnification](../docs/04-windows-and-dock.md#dock-icon-size-and-magnification) | built-in setting | script |
| [Minimise with the scale effect](../docs/04-windows-and-dock.md#minimise-with-the-scale-effect) | built-in setting | script |
| [No bounce when an app opens](../docs/04-windows-and-dock.md#no-bounce-when-an-app-opens) | built-in setting | script |
| [No recent apps in the Dock](../docs/04-windows-and-dock.md#no-recent-apps-in-the-dock) | built-in setting | script |
| [Mission Control groups windows by app](../docs/04-windows-and-dock.md#mission-control-groups-windows-by-app) | built-in setting | script |
| [Apps kept in the Dock](../docs/04-windows-and-dock.md#apps-kept-in-the-dock) | built-in setting | hand |
| [Clicking the wallpaper does not hide windows](../docs/04-windows-and-dock.md#clicking-the-wallpaper-does-not-hide-windows) | built-in setting | script |
| [No gaps between tiled windows](../docs/04-windows-and-dock.md#no-gaps-between-tiled-windows) | built-in setting | script |
| [Desktop icons hidden](../docs/04-windows-and-dock.md#desktop-icons-hidden) | built-in setting | script |

### Finder and menu bar

| Setting | Tag | Set by |
|---|---|---|
| [Search looks in the current folder](../docs/05-finder-and-menu-bar.md#search-looks-in-the-current-folder) | built-in setting | script |
| [Bin empties itself after 30 days](../docs/05-finder-and-menu-bar.md#bin-empties-itself-after-30-days) | built-in setting | script |
| [No Recent Tags in the sidebar](../docs/05-finder-and-menu-bar.md#no-recent-tags-in-the-sidebar) | built-in setting | script |
| [Quick Action: Copy Path](../docs/05-finder-and-menu-bar.md#quick-action-copy-path) | built-in setting | script |
| [Quick Action: Open in Zed](../docs/05-finder-and-menu-bar.md#quick-action-open-in-zed) | third-party app, check policy first | script |
| [Desktop icon size](../docs/05-finder-and-menu-bar.md#desktop-icon-size) | built-in setting | hand |
| [Battery percentage in the menu bar](../docs/05-finder-and-menu-bar.md#battery-percentage-in-the-menu-bar) | built-in setting | script |
| [Spotlight icon hidden from the menu bar](../docs/05-finder-and-menu-bar.md#spotlight-icon-hidden-from-the-menu-bar) | built-in setting | script |
| [Bluetooth in the menu bar](../docs/05-finder-and-menu-bar.md#bluetooth-in-the-menu-bar) | built-in setting | hand |

### Terminal, shell and editor

| Setting | Tag | Set by |
|---|---|---|
| [Ghostty look](../docs/06-terminal-and-shell.md#ghostty-look) | third-party app, check policy first | script |
| [Ghostty corner watermark](../docs/06-terminal-and-shell.md#ghostty-corner-watermark) | third-party app, check policy first | script |
| [Ghostty updates itself](../docs/06-terminal-and-shell.md#ghostty-updates-itself) | third-party app, check policy first | script |
| [Login shell setup (.zprofile)](../docs/06-terminal-and-shell.md#login-shell-setup-zprofile) | third-party app, check policy first | script |
| [Interactive shell setup (.zshrc)](../docs/06-terminal-and-shell.md#interactive-shell-setup-zshrc) | third-party app, check policy first | script |
| [Shell helpers](../docs/06-terminal-and-shell.md#shell-helpers) | third-party app, check policy first | script |
| [Shell banner artwork](../docs/06-terminal-and-shell.md#shell-banner-artwork) | third-party app, check policy first | script |
| [Starship prompt](../docs/06-terminal-and-shell.md#starship-prompt) | third-party app, check policy first | script |
| [Homebrew share folder not group-writable](../docs/06-terminal-and-shell.md#homebrew-share-folder-not-group-writable) | third-party app, check policy first | script |
| [Login shell](../docs/06-terminal-and-shell.md#login-shell) | built-in setting | hand |
| [Zed settings](../docs/06-terminal-and-shell.md#zed-settings) | third-party app, check policy first | script |
| [Claude Code context size](../docs/06-terminal-and-shell.md#claude-code-context-size) | optional extension, your choice per Mac | script |
| [Claude Code leaves no AI credit](../docs/06-terminal-and-shell.md#claude-code-leaves-no-ai-credit) | optional extension, your choice per Mac | script |
| [Git refuses to guess who you are](../docs/06-terminal-and-shell.md#git-refuses-to-guess-who-you-are) | built-in setting | script |
| [Git default branch name](../docs/06-terminal-and-shell.md#git-default-branch-name) | built-in setting | script |
| [Git identity by folder](../docs/06-terminal-and-shell.md#git-identity-by-folder) | built-in setting | hand |
| [Terminal.app profile](../docs/06-terminal-and-shell.md#terminalapp-profile) | built-in setting | hand |

### Vorssaint

| Setting | Tag | Set by |
|---|---|---|
| [Window switcher](../docs/10-vorssaint.md#window-switcher) | third-party app, check policy first | script |
| [Dock previews](../docs/10-vorssaint.md#dock-previews) | third-party app, check policy first | script |
| [Window layout shortcuts](../docs/10-vorssaint.md#window-layout-shortcuts) | third-party app, check policy first | script |
| [Shortcuts left at Vorssaint's own defaults](../docs/10-vorssaint.md#shortcuts-left-at-vorssaints-own-defaults) | third-party app, check policy first | hand |
| [Dynamic Island around the notch](../docs/10-vorssaint.md#dynamic-island-around-the-notch) | third-party app, check policy first | script |
| [Dynamic Island features](../docs/10-vorssaint.md#dynamic-island-features) | third-party app, check policy first | script |
| [Dynamic Island hidden controls](../docs/10-vorssaint.md#dynamic-island-hidden-controls) | third-party app, check policy first | script |
| [Cleaning mode available](../docs/10-vorssaint.md#cleaning-mode-available) | third-party app, check policy first | script |
| [Vorssaint clipboard module off](../docs/10-vorssaint.md#vorssaint-clipboard-module-off) | third-party app, check policy first | script |
| [Opens at login](../docs/10-vorssaint.md#opens-at-login) | third-party app, check policy first | script |
| [Every other Vorssaint module off](../docs/10-vorssaint.md#every-other-vorssaint-module-off) | third-party app, check policy first | script |

### Power and sleep

| Setting | Tag | Set by |
|---|---|---|
| [On the power adapter: never sleep](../docs/08-power-and-sleep.md#on-the-power-adapter-never-sleep) | needs admin rights | script |
| [On the power adapter: display never turns off](../docs/08-power-and-sleep.md#on-the-power-adapter-display-never-turns-off) | needs admin rights | script |
| [On battery: sleep after 1 minute, display off after 2](../docs/08-power-and-sleep.md#on-battery-sleep-after-1-minute-display-off-after-2) | built-in setting | hand |
| [Vorssaint keep-awake while on power](../docs/08-power-and-sleep.md#vorssaint-keep-awake-while-on-power) | third-party app, check policy first | script |
| [Keep-awake stops at 20% battery](../docs/08-power-and-sleep.md#keep-awake-stops-at-20-battery) | third-party app, check policy first | script |
| [Closed-lid keep-awake](../docs/08-power-and-sleep.md#closed-lid-keep-awake) | needs admin rights | hand |
| [System sleep disabled](../docs/08-power-and-sleep.md#system-sleep-disabled) | needs admin rights | hand |
| [Sudoers rule for closed-lid keep-awake](../docs/08-power-and-sleep.md#sudoers-rule-for-closed-lid-keep-awake) | needs admin rights | hand |
| [Keep-awake menu bar icon](../docs/08-power-and-sleep.md#keep-awake-menu-bar-icon) | third-party app, check policy first | script |
| [Mouse jiggle interval](../docs/08-power-and-sleep.md#mouse-jiggle-interval) | personal only, never on a work machine | hand |
| [FileVault disk encryption](../docs/08-power-and-sleep.md#filevault-disk-encryption) | built-in setting | hand |

### Everything else

| Setting | Tag | Set by |
|---|---|---|
| [Language and region](../docs/09-everything-else.md#language-and-region) | built-in setting | hand |
| [AirDrop receiving off](../docs/09-everything-else.md#airdrop-receiving-off) | built-in setting | script |
| [Video wallpaper and screen saver from Aerial](../docs/09-everything-else.md#video-wallpaper-and-screen-saver-from-aerial) | third-party app, check policy first | hand |
| [Safari Develop menu](../docs/09-everything-else.md#safari-develop-menu) | built-in setting | hand |
| [Safari: Allow JavaScript from Apple Events](../docs/09-everything-else.md#safari-allow-javascript-from-apple-events) | personal only, never on a work machine | hand |

### Apps and command line tools

| App or tool | Needed? | Tag |
|---|---|---|
| Ghostty | needed | third-party app, check policy first |
| Vorssaint | needed | third-party app, check policy first |
| Zed | needed | third-party app, check policy first |
| git | needed | third-party app, check policy first |
| gh | needed | third-party app, check policy first |
| starship | needed | third-party app, check policy first |
| fzf | needed | third-party app, check policy first |
| fzf-tab | needed | third-party app, check policy first |
| zsh-autosuggestions | needed | third-party app, check policy first |
| zsh-completions | needed | third-party app, check policy first |
| zsh-fast-syntax-highlighting | needed | third-party app, check policy first |
| zoxide | needed | third-party app, check policy first |
| fnm | needed | third-party app, check policy first |
| uv | nice to have | third-party app, check policy first |
| go | nice to have | third-party app, check policy first |
| rustup | nice to have | third-party app, check policy first |
| pnpm | nice to have | third-party app, check policy first |
| bun | nice to have | third-party app, check policy first |
| yq | nice to have | third-party app, check policy first |
| gitleaks | nice to have | third-party app, check policy first |
| binaryen | nice to have | third-party app, check policy first |
| colima | nice to have | third-party app, check policy first |
| docker | nice to have | third-party app, check policy first |
| kubernetes-cli | nice to have | third-party app, check policy first |
| helm | nice to have | third-party app, check policy first |
| k9s | nice to have | third-party app, check policy first |
| kubectx | nice to have | third-party app, check policy first |
| stern | nice to have | third-party app, check policy first |
| awscli | nice to have | third-party app, check policy first |
| azure-cli | nice to have | third-party app, check policy first |
| gcloud-cli | nice to have | third-party app, check policy first |
| pulumi | nice to have | third-party app, check policy first |
| doctl | nice to have | third-party app, check policy first |
| Xcode | nice to have | third-party app, check policy first |
| Obsidian | nice to have | third-party app, check policy first |
| IINA | nice to have | third-party app, check policy first |
| Aerial | nice to have | third-party app, check policy first |
| T3 Code | extension | optional extension, your choice per Mac |
| Claude | extension | optional extension, your choice per Mac |
| ChatGPT | personal only | personal only, never on a work machine |
| codex | personal only | personal only, never on a work machine |
| Discord | personal only | personal only, never on a work machine |
| Telegram | personal only | personal only, never on a work machine |
| WhatsApp | personal only | personal only, never on a work machine |
| Spotify | personal only | personal only, never on a work machine |
| Steam | personal only | personal only, never on a work machine |
| NetBird | personal only | personal only, never on a work machine |
| syncthing | personal only | personal only, never on a work machine |
