# Apps and command line tools

What is installed on this Mac and how much each one matters. `needed` means the setup on the other pages depends on it. `nice to have` is the development toolbox. `extension` is optional: add it on the Macs where you want it. `personal only` never goes on a work machine.

Install with Homebrew:

```sh
brew bundle --file Brewfile              # needed and nice to have
brew bundle --file Brewfile.extensions   # optional extensions
brew bundle --file Brewfile.personal     # personal machines only
```

Homebrew calls a command line tool a formula and a full Mac app a cask, which is why some install commands say `--cask`.

Or let `./apply.sh apps` install whatever is missing. It only runs `brew install`, never upgrades, and with `--profile work` it installs nothing unless you add `--third-party`.

## Needed

| App or tool | Install | What it is for | Work profile |
|---|---|---|---|
| Ghostty | `brew install --cask ghostty` | Terminal. On the source Mac it came from the official download, the cask is the same app. | third-party app, check policy first |
| Vorssaint | `brew install --cask vorssaint` | Window switcher, Dock previews, window shortcuts, notch panel, keep-awake. Needs Accessibility and Screen Recording. | third-party app, check policy first |
| Zed | `brew install --cask zed` | Code editor. | third-party app, check policy first |
| git | `brew install git` | Current git, newer than the one Apple ships. | third-party app, check policy first |
| gh | `brew install gh` | GitHub command line tool. Also the git credential helper. | third-party app, check policy first |
| starship | `brew install starship` | Shell prompt. | third-party app, check policy first |
| fzf | `brew install fzf` | Fuzzy finder. Powers Ctrl-R history search. | third-party app, check policy first |
| fzf-tab | `brew install fzf-tab` | Tab completion shown as a searchable list. | third-party app, check policy first |
| zsh-autosuggestions | `brew install zsh-autosuggestions` | Grey suggestion from history as you type. | third-party app, check policy first |
| zsh-completions | `brew install zsh-completions` | Extra tab completions. | third-party app, check policy first |
| zsh-fast-syntax-highlighting | `brew install zsh-fast-syntax-highlighting` | Colours commands as you type. | third-party app, check policy first |
| zoxide | `brew install zoxide` | `z part-of-name` jumps to a folder you use often. | third-party app, check policy first |
| fnm | `brew install fnm` | Node version manager. Switches version per project folder. | third-party app, check policy first |

## Nice to have

| App or tool | Install | What it is for | Work profile |
|---|---|---|---|
| uv | `brew install uv` | Python versions and packages. | third-party app, check policy first |
| go | `brew install go` | Go toolchain. | third-party app, check policy first |
| rustup | `brew install rustup` | Rust toolchains. | third-party app, check policy first |
| pnpm | `brew install pnpm` | Node package manager. | third-party app, check policy first |
| bun | `brew install bun` | JavaScript runtime and package manager. | third-party app, check policy first |
| yq | `brew install yq` | YAML on the command line. | third-party app, check policy first |
| gitleaks | `brew install gitleaks` | Scans repositories for committed secrets. | third-party app, check policy first |
| binaryen | `brew install binaryen` | WebAssembly tools. | third-party app, check policy first |
| colima | `brew install colima` | Runs containers without Docker Desktop. | third-party app, check policy first |
| docker | `brew install docker` | Docker command line client (used with colima). | third-party app, check policy first |
| kubernetes-cli | `brew install kubernetes-cli` | kubectl. | third-party app, check policy first |
| helm | `brew install helm` | Kubernetes package manager. | third-party app, check policy first |
| k9s | `brew install k9s` | Terminal dashboard for Kubernetes. | third-party app, check policy first |
| kubectx | `brew install kubectx` | Switch Kubernetes cluster and namespace. | third-party app, check policy first |
| stern | `brew install stern` | Tail logs from several pods. | third-party app, check policy first |
| awscli | `brew install awscli` | AWS command line. | third-party app, check policy first |
| azure-cli | `brew install --cask azure-cli` | Azure command line. | third-party app, check policy first |
| gcloud-cli | `brew install --cask gcloud-cli` | Google Cloud command line. | third-party app, check policy first |
| pulumi | `brew install pulumi` | Infrastructure as code. | third-party app, check policy first |
| doctl | `brew install doctl` | DigitalOcean command line. | third-party app, check policy first |
| Xcode | App Store | From the App Store. Large. The Command Line Tools alone are enough for most work. | third-party app, check policy first |
| Obsidian | `brew install --cask obsidian` | Notes. | third-party app, check policy first |
| IINA | `brew install --cask iina` | Video player. Not set as the default player. | third-party app, check policy first |
| Aerial | `brew install --cask aerial` | Video wallpaper and screen saver. | third-party app, check policy first |

## Optional extensions

Not part of the base setup. They are on this Mac, so the personal profile includes them. With `--profile work` they are skipped unless you add `--extensions`, and at work that means only a tool the employer allows, signed in with a work account.

| App or tool | Install | What it is for | Work profile |
|---|---|---|---|
| T3 Code | `brew install --cask t3-code` | AI coding app. Kept in the Dock on this Mac. | optional extension, your choice per Mac |
| Claude | `brew install --cask claude` | AI assistant app. | optional extension, your choice per Mac |

## Personal only

| App or tool | Install | What it is for | Work profile |
|---|---|---|---|
| ChatGPT | official download | AI assistant app, personal account. | personal only, never on a work machine |
| codex | `brew install --cask codex` | AI coding command line tool, personal account. | personal only, never on a work machine |
| Discord | `brew install --cask discord` | Chat. Needs Screen & System Audio Recording to share a screen. | personal only, never on a work machine |
| Telegram | `brew install --cask telegram-desktop` | Chat. | personal only, never on a work machine |
| WhatsApp | `brew install --cask whatsapp` | Chat. | personal only, never on a work machine |
| Spotify | `brew install --cask spotify` | Music. Adds a helper that opens at login. | personal only, never on a work machine |
| Steam | `brew install --cask steam` | Games. Opens at login. | personal only, never on a work machine |
| NetBird | official download | Mesh VPN client. Installs a system service. | personal only, never on a work machine |
| syncthing | `brew install syncthing` | File sync tool. Runs as a background service. | personal only, never on a work machine |

## Tools that do not come from Homebrew

- **Homebrew itself:** installed from https://brew.sh. Everything above depends on it.
- **Xcode Command Line Tools:** `xcode-select --install`. Gives git, compilers and `make`.
- **Rosetta 2:** installed, for the occasional Intel-only tool. `softwareupdate --install-rosetta --agree-to-license`.
- **Node:** version 24 (the current long-term release) through fnm, set as default. `fnm install 24 && fnm default 24`.
- **Python:** 3.14 through uv, linked into `~/.local/bin`. `uv python install 3.14 --default`.
- **Rust:** the stable toolchain through rustup. `rustup toolchain install stable`.
- **age (file encryption):** built with Go. `go install filippo.io/age/cmd/...@latest`.

## Apps that open at login

On this Mac: Vorssaint, Aerial, T3 Code, and from the personal-only list Steam, a Spotify helper and the mesh VPN. Manage them in System Settings > General > Login Items & Extensions. Only Vorssaint matters for this setup.

## Default apps

Nothing has been changed: Safari is the default browser and no file type has a custom default app.

## Apple's own apps

GarageBand, iMovie, Keynote, Numbers and Pages are the copies that came with the Mac. Nothing is configured in them.
