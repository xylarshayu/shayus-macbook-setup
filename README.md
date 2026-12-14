# Shayu's MacBook setup

How my MacBook is set up, written down so I can set up the next Mac the same way in under an hour.

It holds two things:

- **A record.** Every setting I rely on, in plain words: what it does, the exact value on my Mac, how to set it with a script, and where to click to set it by hand.
- **Two scripts.** `apply.sh` makes a Mac match the record. `verify.sh` shows, setting by setting, whether it does.

Recorded from a MacBook Air (Apple M5) on macOS 26.7. It covers 89 settings in 9 areas and 48 apps and tools.

## A new Mac in order

About an hour, most of it waiting for downloads.

1. **Finish Apple's setup assistant**, name the Mac, sign in. [Manual steps](docs/manual-steps.md#1-before-any-script)
2. **Fix the keyboard layout** so the key left of 1 types backtick and tilde. By hand, two minutes. [Keyboard and input](docs/01-keyboard-and-input.md#input-source-abc-extended-instead-of-abc-india)
3. **Get this repository**: `xcode-select --install`, then `git clone https://github.com/xylarshayu/shayus-macbook-setup.git`, then `cp local.conf.example local.conf` and edit the two names in it. [Per-machine values](docs/06-terminal-and-shell.md#per-machine-values)
4. **See what would change**: `./apply.sh --dry-run`. Changes nothing.
5. **Apply the built-in settings**: `./apply.sh keyboard clipboard trackpad windows finder other`. No installs and no administrator password. Say yes when it offers to restart the Dock, Finder and Control Centre. [What each section covers](#the-pages)
6. **Install Homebrew**, then the apps: `./apply.sh apps`, or `brew bundle --file Brewfile`. [Apps](docs/07-apps.md)
7. **Terminal and shell**: `./apply.sh terminal`, then open Ghostty. [Terminal, shell and editor](docs/06-terminal-and-shell.md)
8. **Vorssaint**: open it, grant its two permissions, quit it, run `./apply.sh vorssaint`, open it again. [Vorssaint](docs/10-vorssaint.md#setting-it-up-on-another-mac)
9. **Power**: `./apply.sh power`. It says what needs sudo and asks before running it. [Power and sleep](docs/08-power-and-sleep.md)
10. **Language runtimes**: Node, Python and Rust, one command each. [Tools that do not come from Homebrew](docs/07-apps.md#tools-that-do-not-come-from-homebrew)
11. **The by-hand checklist**: permissions, sign-ins, Dock contents, wallpaper. [Manual steps](docs/manual-steps.md)
12. **Check**: `./verify.sh`. Every line should say OK.

On a company Mac, read [profiles/work.md](profiles/work.md) first and use `--profile work`. For a quick pass on somebody else's Mac, use the [short version](minimal/README.md).

## The pages

| Page | What is in it | Section name |
|---|---|---|
| [Keyboard and input](docs/01-keyboard-and-input.md) | Keyboard layout (the tilde key), key repeat, keyboard navigation | `keyboard` |
| [Clipboard and screenshots](docs/02-clipboard-and-screenshots.md) | Screenshots to the clipboard, clipboard history | `clipboard` |
| [Trackpad and mouse](docs/03-trackpad-and-mouse.md) | Tap to click, pointer speed, Force Click off, tap and drag | `trackpad` |
| [Windows, Dock and appearance](docs/04-windows-and-dock.md) | Dark look, hidden Dock, desktop behaviour | `windows` |
| [Finder and menu bar](docs/05-finder-and-menu-bar.md) | Finder search and Bin, Copy Path and Open in Zed, menu bar icons | `finder` |
| [Terminal, shell and editor](docs/06-terminal-and-shell.md) | Ghostty, zsh and what it does, prompt, Zed, Claude Code, git | `terminal` |
| [Apps and command line tools](docs/07-apps.md) | Every app, marked needed, nice to have, optional extension or personal only | `apps` |
| [Power and sleep](docs/08-power-and-sleep.md) | Always on while plugged in, closed-lid running | `power` |
| [Everything else](docs/09-everything-else.md) | Region, AirDrop, wallpaper, Safari, and what is left out on purpose | `other` |
| [Vorssaint](docs/10-vorssaint.md) | Window switcher, Dock previews, window shortcuts, notch panel | `vorssaint` |
| [Manual steps](docs/manual-steps.md) | The checklist of things no script can do | |

Each setting is marked **FACT** (the value was read from my Mac) or **INFERENCE** (worked out from something else, with the reason given).

The click paths are written for macOS 26. They were written from knowledge of the system, not clicked through one by one, so if a path is off by a label, the setting is still where the page says.

## The scripts

```sh
./verify.sh                      # compare this Mac with the record, change nothing
./verify.sh keyboard power       # only those sections
./apply.sh --dry-run             # print what would change, change nothing
./apply.sh trackpad              # apply one section
./apply.sh                       # apply everything (personal profile)
./apply.sh --profile work        # built-in settings only
./apply.sh --list                # list the section names
```

What `apply.sh` promises:

- **Safe to run again.** It reads each value first and only changes what differs.
- **One section at a time** if you want. Sections match the pages above.
- **`--dry-run` changes nothing** and prints, for each difference, the command it would run or the file it would write.
- **No sudo without saying so.** `sudo` runs a command with administrator rights and asks for the password. Before such a step it prints the command and the reason, and asks. Only the two power settings need it.
- **No restarts without asking.** Some changes show only after the Dock, Finder or Control Centre restarts. It asks at the end, and in a dry run it never asks.
- **Old files are kept.** Before it writes or edits a config file it copies the existing one to a `.bak` file next to it.
- **It checks its own work.** After each change it reads the value back. If the value did not change, for example because a company profile locks it, the line says FAILED instead of SET.

`verify.sh` prints one line per setting: expected, actual, and OK or DIFF. It exits with status 1 if anything differs.

Both read the same two tables, so the record and the scripts cannot drift apart:

- [`settings/defaults.tsv`](settings/defaults.tsv): one row per stored value.
- [`apps/apps.tsv`](apps/apps.tsv): one row per app or tool.

Settings that are more than a single stored value (config files, the keyboard layout, power management) are in [`lib/items.sh`](lib/items.sh).

## Profiles

- **[personal](profiles/personal.md)**: everything. The default.
- **[work](profiles/work.md)**: for a company-managed Mac. Built-in settings only, unless you add `--third-party`, `--admin` or `--extensions` after checking policy. Personal-only items are never applied. The page also lists everything here that has security weight.
- **[minimal](minimal/README.md)**: the short version. 18 built-in settings for any Mac, in about ten minutes.

## What is tested and what is not

Tested on the Mac this was recorded from:

- **The record matches.** `./verify.sh` reports every setting as matching and `./apply.sh --dry-run` reports nothing to change.
- **Differences are detected.** Checked against a deliberately altered copy of the tables.
- **Config files land correctly.** The steps that write files (shell, Ghostty, Starship, Zed, git, the Finder Quick Actions) were run against an empty folder standing in for a home folder, then verified, then run again over edited files to confirm the `.bak` copies.
- **The write logic.** Run against a stand-in for the `defaults` command, including a setting that refuses to change.

Not yet tested, because it needs a second Mac: real `defaults write` commands taking effect, the Homebrew installs, the `sudo pmset` steps, the restart prompts, and whether Vorssaint accepts settings written from outside the app. Treat the first run on a new Mac as the test, and start with `--dry-run`.

## Layout

```
apply.sh, verify.sh     the two scripts
lib/                    their shared code
settings/defaults.tsv   every stored value
apps/apps.tsv           every app and tool
Brewfile                apps for any Mac
Brewfile.extensions     optional extensions: the Claude app and T3 Code
Brewfile.personal       apps for personal Macs only
files/                  config files: Ghostty, zsh, Starship, Zed, Claude Code, git example, Finder Quick Actions
docs/                   one page per area, plus the manual checklist
profiles/               personal and work
minimal/                the short version
local.conf.example      per-machine names, copied to local.conf
```
