# Personal profile

Everything, for a Mac that is mine. This is the default profile, so no flag is needed.

```sh
./apply.sh --dry-run
./apply.sh
./verify.sh
```

## What it adds over the work profile

- **Third-party apps and their settings**: Ghostty, Vorssaint, Zed, the shell plugins and the development tools, without the extra `--third-party` flag.
- **Items that need admin rights**: the two power settings. `apply.sh` still prints the command and asks before it runs `sudo`.
- **Optional extensions**, from `Brewfile.extensions`: the Claude app and T3 Code. They are on this Mac, so this profile includes them. To leave them off another personal Mac, install from the Brewfiles you want instead of running `./apply.sh apps`.
- **Personal-only apps**, from `Brewfile.personal`: chat apps, games, music, a mesh VPN client, a file sync tool, and the other AI tools signed in with personal accounts.

## What still has to be done by hand

Everything in [docs/manual-steps.md](../docs/manual-steps.md). The ones that matter most on a personal Mac:

- **The keyboard layout.** No script sets it.
- **Vorssaint's permissions and closed-lid support.** Closed-lid support installs a sudoers rule and disables system sleep. It is a choice, made per Mac. [Security notes](../docs/08-power-and-sleep.md#security-notes)
- **Safari: Allow JavaScript from Apple Events.** On this Mac it is on because one automation task needed it. `apply.sh` never turns it on. Decide per Mac whether you still want it.

## What this repository leaves out on purpose

Computer names, accounts, network and sharing settings, and personal background jobs. See [Everything else](../docs/09-everything-else.md#deliberately-not-recorded-here).
