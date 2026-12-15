# Terminal, shell and editor

The terminal (Ghostty), the shell (zsh, the one macOS ships), the prompt, and the editor (Zed).

The shell setup is small on purpose: plugins come from Homebrew and are loaded directly, there is no plugin framework, and nothing is downloaded when a shell starts.

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [Ghostty look](#ghostty-look) | See `files/ghostty/config.ghostty` | third-party app, check policy first |
| [Ghostty corner watermark](#ghostty-corner-watermark) | On, using a personal image that is not in this repository | third-party app, check policy first |
| [Ghostty updates itself](#ghostty-updates-itself) | On | third-party app, check policy first |
| [Login shell setup (.zprofile)](#login-shell-setup-zprofile) | See `files/shell/zprofile` | third-party app, check policy first |
| [Interactive shell setup (.zshrc)](#interactive-shell-setup-zshrc) | See `files/shell/zshrc` | third-party app, check policy first |
| [Shell helpers](#shell-helpers) | See `files/shell/interactive.zsh` | third-party app, check policy first |
| [Shell banner artwork](#shell-banner-artwork) | See `files/shell/logo.ansi` (24 lines of ANSI colour art) | third-party app, check policy first |
| [Starship prompt](#starship-prompt) | See `files/shell/starship.toml` | third-party app, check policy first |
| [Homebrew share folder not group-writable](#homebrew-share-folder-not-group-writable) | Mode 755 | third-party app, check policy first |
| [Login shell](#login-shell) | /bin/zsh (the macOS default) | built-in setting |
| [Zed settings](#zed-settings) | See `files/zed/settings.json` | third-party app, check policy first |
| [Claude Code context size](#claude-code-context-size) | 256,000 tokens | optional extension, your choice per Mac |
| [Claude Code leaves no AI credit](#claude-code-leaves-no-ai-credit) | Commit and pull request credit empty, session link off | optional extension, your choice per Mac |
| [Git refuses to guess who you are](#git-refuses-to-guess-who-you-are) | true | built-in setting |
| [Git default branch name](#git-default-branch-name) | main | built-in setting |
| [Git identity by folder](#git-identity-by-folder) | Pattern only: see `files/git/gitconfig.example` | built-in setting |
| [Terminal.app profile](#terminalapp-profile) | Clear Dark, as default and startup profile | built-in setting |

Apply this page: `./apply.sh terminal`. Check it: `./verify.sh terminal`.

## Settings

### Ghostty look

The terminal's appearance: built-in JetBrains Mono at size 14, 10 points of padding, black background at 75% opacity with blur 20, soft white text, minimum contrast 1.1.

- **On this Mac:** See `files/ghostty/config.ghostty`
- **By script:** `./apply.sh terminal` writes the file to `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` and keeps the old one as a `.bak` copy.
- **By hand:** Ghostty > Settings opens the config file in an editor. Paste the contents of `files/ghostty/config.ghostty`, save, then Ghostty > Reload Configuration.
- **Basis:** FACT, read from this Mac.
- **Why:** Opacity was first 0.90, then lowered. 75% was judged to look much better.
- **Work profile:** third-party app, check policy first.

### Ghostty corner watermark

A faint image in the bottom-right corner of every terminal window, at 6% opacity.

- **On this Mac:** On, using a personal image that is not in this repository
- **By script:** `apply.sh` adds `files/ghostty/watermark.ghostty` to the config only when the image exists at `~/.config/xylar-shell/backgrounds/shayu-outline.png`. Copy the image there yourself first.
- **By hand:** Paste the watermark block under the main config and point `background-image` at your image.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Ghostty updates itself

Ghostty checks for and installs its own updates.

- **On this Mac:** On
- **By script:** `./apply.sh terminal` runs:
  ```sh
  defaults write com.mitchellh.ghostty SUAutomaticallyUpdate -bool true
  ```
- **By hand:** Accept the update prompt on first launch.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Login shell setup (.zprofile)

Runs once per login shell: puts Homebrew on the PATH (the list of folders the shell searches for commands), then personal commands in ~/.local/bin, the default Node version, and Rust, Go and Bun tool folders.

- **On this Mac:** See `files/shell/zprofile`
- **By script:** `./apply.sh terminal` writes `~/.zprofile` and keeps the old one as a `.bak` copy.
- **By hand:** Copy `files/shell/zprofile` to `~/.zprofile`.
- **Lines for one Mac only:** put them in `~/.zprofile.local`, which `~/.zprofile` reads last and this repository never writes. Blocks that other tools add between `# <name>-start` and `# <name>-end` lines (some security agents do this) are kept when the script rewrites the file, and `verify.sh` ignores them.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Interactive shell setup (.zshrc)

Everything the shell does while you type. Listed one by one under What the shell does on this page.

- **On this Mac:** See `files/shell/zshrc`
- **By script:** `./apply.sh terminal` writes `~/.zshrc` and keeps the old one as a `.bak` copy.
- **By hand:** Copy `files/shell/zshrc` to `~/.zshrc`.
- **Lines for one Mac only:** put them in `~/.zshrc.local`, which `~/.zshrc` reads last and this repository never writes. Blocks that other tools add between `# <name>-start` and `# <name>-end` lines (some security agents do this) are kept when the script rewrites the file, and `verify.sh` ignores them.
- **Basis:** FACT, read from this Mac.
- **Why:** A deliberately small set: plugins loaded straight from Homebrew, no plugin framework, nothing downloaded at shell start.
- **Work profile:** third-party app, check policy first.

### Shell helpers

Short commands: `cls` clears the screen, `ll` is a detailed file list, `gs` is git status, `py` is python3, `mkcd DIR` makes a folder and enters it, `neofetch` (also `my-pc`, `this-pc`) prints the banner with live system details.

- **On this Mac:** See `files/shell/interactive.zsh`
- **By script:** `./apply.sh terminal` writes `~/.config/xylar-shell/interactive.zsh`.
- **By hand:** Copy the file to `~/.config/xylar-shell/interactive.zsh`.
- **Basis:** FACT, read from this Mac.
- **Why:** Hand-picked from the older My-Zshell repository.
- **Work profile:** third-party app, check policy first.

### Shell banner artwork

The coloured logo that `neofetch` prints next to the system details.

- **On this Mac:** See `files/shell/logo.ansi` (24 lines of ANSI colour art)
- **By script:** `./apply.sh terminal` copies it to `~/.config/xylar-shell/logo.ansi`.
- **By hand:** Copy the file to `~/.config/xylar-shell/logo.ansi`.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Starship prompt

The prompt: a short machine label, the folder (last three levels), git branch and status, Node and Python versions when relevant, how long the last command took if over 2 seconds, then the arrow on its own line.

- **On this Mac:** See `files/shell/starship.toml`
- **By script:** `./apply.sh terminal` writes `~/.config/starship.toml`. The machine label comes from `PROMPT_LABEL` in `local.conf`.
- **By hand:** Copy the file to `~/.config/starship.toml` and replace `@@PROMPT_LABEL@@` with a short name for the Mac.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Homebrew share folder not group-writable

zsh refuses to load completions from a folder other users could write to, and prints a warning at every shell start. Removing group write stops that.

- **On this Mac:** Mode 755
- **By script:** `./apply.sh terminal` runs `chmod go-w /opt/homebrew/share`. No sudo needed: you own the folder.
- **By hand:** Run `chmod go-w /opt/homebrew/share` in a terminal.
- **Basis:** FACT, read from this Mac.
- **Work profile:** third-party app, check policy first.

### Login shell

The shell that opens in a new terminal.

- **On this Mac:** /bin/zsh (the macOS default)
- **By script:** Not scripted. `verify.sh` checks it.
- **By hand:** Nothing to do on a new Mac.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Zed settings

Editor settings: VS Code keyboard shortcuts, built-in AI features off, theme follows the system (Ayu Light and Ayu Dark), interface font 16 and editor font 15, `zed FILE` opens a new window, all project folders trusted, and Zed's telemetry (crash diagnostics and usage metrics) left on.

- **On this Mac:** See `files/zed/settings.json`
- **By script:** `./apply.sh terminal` writes `~/.config/zed/settings.json`.
- **By hand:** In Zed press Cmd+, and paste the file contents.
- **Basis:** FACT, read from this Mac.
- **Security:** `trust_all_worktrees` lets every opened folder run its own tasks and language servers without asking. On a work Mac leave it out and trust folders one by one. Telemetry is on, so Zed sends crash reports and usage data to its maker: on a work Mac set both to false unless policy allows it.
- **Work profile:** third-party app, check policy first.

### Claude Code context size

Claude Code is an AI coding tool that runs in the terminal. A token is a piece of text, roughly three quarters of a word. When a conversation grows to about 256,000 tokens, Claude Code summarises the older part and carries on from the summary. A larger number keeps more of the conversation word for word and costs more per message.

- **On this Mac:** `"autoCompactWindow": 256000` in `~/.claude/settings.json`
- **By script:** `./apply.sh terminal` sets that one key. Every other key in the file is kept, and the old file is kept as a `.bak` copy. The file is rewritten with its keys in alphabetical order.
- **By hand:** Open `~/.claude/settings.json` and add the line. `files/claude/settings.json` shows it.
- **Basis:** FACT for the value, read from this Mac. INFERENCE for what it does, taken from the key's name and from watching it happen.
- **Work profile:** optional extension, your choice per Mac.

### Claude Code leaves no AI credit

By default Claude Code adds a line crediting itself to the commits and pull requests it writes, and a link back to the session. These three keys turn that off: the commit text and the pull request text are set to empty, and the session link is off. Commits then carry only the author's name.

- **On this Mac:** `"attribution": { "commit": "", "pr": "", "sessionUrl": false }` in `~/.claude/settings.json`
- **By script:** `./apply.sh terminal` sets those three keys. Every other key in the file is kept, and the old file is kept as a `.bak` copy.
- **By hand:** Open `~/.claude/settings.json` and add the block. `files/claude/settings.json` shows it.
- **Basis:** FACT, read from this Mac.
- **Security:** Some employers and some open-source projects ask that AI help be disclosed on a commit or a pull request. Check the rule where you work before using this there.
- **Work profile:** optional extension, your choice per Mac.

### Git refuses to guess who you are

With `user.useConfigOnly` git will not commit unless a name and email are set for that folder. Stops commits going out under the wrong identity.

- **On this Mac:** true
- **By script:** `./apply.sh terminal` runs `git config --global user.useConfigOnly true`.
- **By hand:** Run the same command.
- **Basis:** FACT, read from this Mac.
- **Why:** Decision recorded when the Mac was set up: identity is chosen by folder, never globally.
- **Work profile:** built-in setting.

### Git default branch name

New repositories start on `main`.

- **On this Mac:** main
- **By script:** `./apply.sh terminal` runs `git config --global init.defaultBranch main`.
- **By hand:** Run the same command.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Git identity by folder

Each workspace folder pulls in its own small config file with the name and email for that context, so personal and work repositories never mix identities.

- **On this Mac:** Pattern only: see `files/git/gitconfig.example`
- **By script:** Not scripted: the folder names and identities are yours to fill in. Copy the example and edit it.
- **By hand:** Edit `~/.gitconfig` following the example.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Terminal.app profile

The look of Apple's own Terminal, which is only a fallback here.

- **On this Mac:** Clear Dark, as default and startup profile
- **By script:** Not scripted. `verify.sh` checks it.
- **By hand:** Terminal > Settings > Profiles > Clear Dark > Default.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

## What the shell does

All of this comes from `files/shell/zshrc` and needs the Homebrew packages on the [apps page](07-apps.md).

- **History:** 100,000 commands, written with timestamps and shared between open terminals. Duplicates in a row are stored once. A command typed with a leading space is not stored.
- **Suggestions as you type:** the most recent matching command from history appears in grey. Press the right arrow to accept it.
- **Colour as you type:** valid commands, paths and strings are coloured before you press Return.
- **Ctrl-R:** searches history in a fuzzy list (fzf). Ctrl-T and Alt-C are left off.
- **Tab:** completions open as a searchable list (fzf-tab), and matching ignores upper and lower case.
- **`z part-of-name`:** jumps to a folder you use often (zoxide). `zi` picks from a list. `cd` itself is unchanged.
- **Node version per project:** entering a folder with a version file switches Node (fnm).
- **Prompt:** Starship, described above.
- **Quiet in scripts:** the plugins only load in a real terminal, so automated shells start fast and print nothing extra.

## Per-machine values

Three things differ between Macs and are not stored in this repository. `apply.sh` fills them in:

- `PROMPT_LABEL`: the short name at the start of the prompt. Set it in `local.conf` (copy `local.conf.example`).
- `COMPUTER_FALLBACK`: the name the banner shows if macOS reports no computer name. Also in `local.conf`.
- The home folder path inside the Ghostty watermark line: taken from `$HOME`.

`verify.sh` ignores comment lines and blank lines when it compares the shell and Ghostty files, so you can annotate your own copies.

## Where this shell setup comes from

The helpers and the banner artwork are picked from my older shell repository, My-Zshell, which is an Oh My Zsh and Powerlevel10k setup. This Mac does not use either of those: it uses Starship for the prompt and loads the few plugins it needs straight from Homebrew.

## Left at the macOS default

- **Fonts:** none installed. Ghostty uses the JetBrains Mono that is built into it.
- **`cd`:** not replaced by zoxide.
- **Zed keymap file:** none. The VS Code base keymap is the only change.
