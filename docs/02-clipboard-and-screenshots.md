# Clipboard and screenshots

What happens when you copy something or take a screenshot.

**In one line each:** screenshots land on the clipboard because the screenshot destination is set to Clipboard. Clipboard history is the one built into macOS 26, inside Spotlight, kept for 7 days.

How it works day to day:

1. Press Cmd+Shift+4 and drag over part of the screen (or Cmd+Shift+3 for the whole screen). Nothing is saved to the desktop. The picture is on the clipboard.
2. Press Cmd+V wherever you want it.
3. To get an older copy back, text or picture, press Cmd+Space, then Cmd+4. Pick the entry and press Return.

No third-party clipboard app is involved. The screenshot shortcuts themselves are the standard ones.

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [Screenshots go to the clipboard](#screenshots-go-to-the-clipboard) | Destination: Clipboard | built-in setting |
| [Clipboard history](#clipboard-history) | On | built-in setting |
| [Clipboard history kept for 7 days](#clipboard-history-kept-for-7-days) | 604800 seconds, which is 7 days. The choices are 30 minutes, 8 hours and 7 days. | built-in setting |

Apply this page: `./apply.sh clipboard`. Check it: `./verify.sh clipboard`.

## Settings

### Screenshots go to the clipboard

Every screenshot (Cmd+Shift+3, Cmd+Shift+4, Cmd+Shift+5) is put on the clipboard instead of saved as a file on the desktop. Paste it straight into a chat or document.

- **On this Mac:** Destination: Clipboard
- **By script:** `./apply.sh clipboard` runs:
  ```sh
  defaults write com.apple.screencapture target -string clipboard
  ```
- **By hand:** Press Cmd+Shift+5, open Options, under Save to pick Clipboard. The choice is remembered.
- **Basis:** FACT, read from this Mac.
- **Why:** Set by changing the default destination rather than the shortcuts. Confirmed working: Cmd+Shift+4, then paste.
- **Work profile:** built-in setting.

### Clipboard history

macOS 26 keeps a list of recent copies inside Spotlight. Press Cmd+Space, then Cmd+4 to open it, pick an entry and press Return to paste it. Because screenshots go to the clipboard, they appear in this list too.

- **On this Mac:** On
- **By script:** `./apply.sh clipboard` runs:
  ```sh
  defaults write com.apple.Spotlight PasteboardHistoryEnabled -bool true
  ```
- **By hand:** Press Cmd+Space then Cmd+4 and accept the prompt to turn clipboard history on. Or System Settings > Spotlight > Results from Clipboard.
- **Basis:** FACT, read from this Mac.
- **Note:** The value is a fact. That writing the key from a script is enough to switch the feature on is not tested: if the list stays empty, switch it on by hand.
- **Security:** Keeps everything you copy, including passwords and tokens, readable for the retention period. See the security notes on this page.
- **Work profile:** built-in setting.

### Clipboard history kept for 7 days

How long entries stay in the clipboard history before macOS deletes them.

- **On this Mac:** 604800 seconds, which is 7 days. The choices are 30 minutes, 8 hours and 7 days.
- **By script:** `./apply.sh clipboard` runs:
  ```sh
  defaults write com.apple.Spotlight PasteboardHistoryTimeout -int 604800
  ```
- **By hand:** System Settings > Spotlight > Results from Clipboard, choose 7 days.
- **Basis:** FACT, read from this Mac.
- **Security:** 7 days is the longest choice. On a work Mac the shorter choices keep copied secrets around for less time.
- **Work profile:** built-in setting.

## Security notes

Clipboard history is convenient and it is also a store of everything you copied in the last 7 days.

- **What it keeps:** every copy, including passwords, tokens and one-time codes, until the retention period ends or you clear it.
- **Password managers:** well-behaved password managers mark what they copy as concealed, and clipboard tools are expected to skip concealed copies. Apple has not documented whether the built-in history honours that mark. One user report says a password copied from a password manager did not appear in the list. Treat that as unconfirmed.
- **Per-app exclusions:** no list of excluded apps was found in System Settings on macOS 26.7.
- **How to check on your own Mac:** copy a password from your password manager, press Cmd+Space then Cmd+4, and see whether it is listed. That one test answers the question for your setup.
- **How to reduce the exposure:** choose 30 minutes or 8 hours instead of 7 days, clear the list from the clipboard view when you have copied something sensitive, and prefer the password manager's autofill over copy and paste.
- **Screenshots:** a screenshot of something sensitive also sits in the history for the same period.

## Left at the macOS default

- **Screenshot shortcuts:** Cmd+Shift+3 (screen), Cmd+Shift+4 (selection), Cmd+Shift+5 (options panel).
- **Spotlight shortcut:** Cmd+Space.
- **Floating thumbnail after a screenshot, file format, file name:** no stored value.
