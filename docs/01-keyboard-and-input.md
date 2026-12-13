# Keyboard and input

How the keyboard types and repeats.

**The tilde key in one line:** the key left of 1 types backtick and tilde because the keyboard layout is ABC Extended instead of ABC India. Nothing is remapped.

A Mac set up with India as its region starts with the ABC India layout, where that key types the rupee sign. Swapping the layout is the whole fix, and it is the one step on this page that has to be done by hand.

## Summary

| Setting | On this Mac | Work profile |
|---|---|---|
| [Input source: ABC Extended instead of ABC India](#input-source-abc-extended-instead-of-abc-india) | ABC Extended is the only keyboard layout. ABC India was removed. | built-in setting |
| [No key remapping](#no-key-remapping) | None in use. | built-in setting |
| [Key repeat rate](#key-repeat-rate) | 2, the fastest setting on the slider | built-in setting |
| [Delay until repeat](#delay-until-repeat) | 15, the shortest setting on the slider | built-in setting |
| [Keyboard navigation](#keyboard-navigation) | On | built-in setting |
| [Capitalise words automatically](#capitalise-words-automatically) | On (the macOS default) | built-in setting |
| [Full stop with double space](#full-stop-with-double-space) | On (the macOS default) | built-in setting |
| [Shortcut for previous input source](#shortcut-for-previous-input-source) | Off | built-in setting |
| [Shortcut for next input source](#shortcut-for-next-input-source) | On | built-in setting |
| [Emoji mix suggestions](#emoji-mix-suggestions) | Off | built-in setting |
| [Input menu in the menu bar](#input-menu-in-the-menu-bar) | Hidden (normal with a single input source) | built-in setting |

Apply this page: `./apply.sh keyboard`. Check it: `./verify.sh keyboard`.

## Settings

### Input source: ABC Extended instead of ABC India

Decides which character each key types. With ABC India the key left of 1 types the rupee sign. With ABC Extended it types backtick, and tilde with Shift. This is the whole tilde key fix: no key is remapped.

- **On this Mac:** ABC Extended is the only keyboard layout. ABC India was removed.
- **By script:** Not scripted. Input sources set from a script only take effect after logging out and are easy to get wrong, so `verify.sh` checks it and `apply.sh` points here.
- **By hand:** System Settings > Keyboard > Text Input > Edit. Press +, pick English > ABC Extended, add it. Then select ABC India and press - to remove it.
- **Basis:** FACT, read from this Mac.
- **Why:** Done by hand in System Settings on the first day.
- **Work profile:** built-in setting.

### No key remapping

Confirms nothing else changes what keys do: no `hidutil` remap, no custom layout file, no key bindings file.

- **On this Mac:** None in use.
- **By script:** Nothing to set. `verify.sh` runs `hidutil property --get UserKeyMapping` and expects no mapping.
- **By hand:** Nothing to do.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Key repeat rate

How fast a key repeats while you hold it down.

- **On this Mac:** 2, the fastest setting on the slider
- **By script:** `./apply.sh keyboard` runs:
  ```sh
  defaults write -g KeyRepeat -float 2
  ```
- **By hand:** System Settings > Keyboard > Key repeat rate. Drag fully to Fast.
- **Basis:** FACT, read from this Mac.
- **Note:** Takes effect in apps opened after the change, fully after logging out and in.
- **Work profile:** built-in setting.

### Delay until repeat

How long you hold a key before it starts repeating.

- **On this Mac:** 15, the shortest setting on the slider
- **By script:** `./apply.sh keyboard` runs:
  ```sh
  defaults write -g InitialKeyRepeat -float 15
  ```
- **By hand:** System Settings > Keyboard > Delay until repeat. Drag fully to Short.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Keyboard navigation

Lets Tab move between every control in a window (buttons, lists, checkboxes), not only text boxes.

- **On this Mac:** On
- **By script:** `./apply.sh keyboard` runs:
  ```sh
  defaults write -g AppleKeyboardUIMode -int 2
  ```
- **By hand:** System Settings > Keyboard > Keyboard navigation, switch on.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Capitalise words automatically

Capitalises the first word of a sentence as you type.

- **On this Mac:** On (the macOS default)
- **By script:** `./apply.sh keyboard` runs:
  ```sh
  defaults write -g NSAutomaticCapitalizationEnabled -bool true
  ```
- **By hand:** System Settings > Keyboard > Text Input > Edit > Capitalise words automatically.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Full stop with double space

Typing two spaces inserts a full stop.

- **On this Mac:** On (the macOS default)
- **By script:** `./apply.sh keyboard` runs:
  ```sh
  defaults write -g NSAutomaticPeriodSubstitutionEnabled -bool true
  ```
- **By hand:** System Settings > Keyboard > Text Input > Edit > Add full stop with double-space.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

### Shortcut for previous input source

Control+Space would switch to the previous input source.

- **On this Mac:** Off
- **By script:** Not scripted. `verify.sh` reads symbolic hotkey 60, which is the number macOS uses internally for this shortcut.
- **By hand:** System Settings > Keyboard > Keyboard Shortcuts > Input Sources > Select the previous input source, untick.
- **Basis:** FACT, read from this Mac.
- **Note:** It was already off in a snapshot taken on the day the Mac was first set up. With one input source it does nothing either way.
- **Work profile:** built-in setting.

### Shortcut for next input source

Control+Option+Space switches to the next input source.

- **On this Mac:** On
- **By script:** Not scripted. `verify.sh` reads symbolic hotkey 61, which is the number macOS uses internally for this shortcut.
- **By hand:** System Settings > Keyboard > Keyboard Shortcuts > Input Sources > Select next source in Input menu, tick.
- **Basis:** INFERENCE. The only keyboard shortcut that differs from the earlier snapshot. Most likely macOS switched it on while input sources were being changed.
- **Work profile:** built-in setting.

### Emoji mix suggestions

Suggestions for combined emoji in the emoji picker.

- **On this Mac:** Off
- **By script:** not written by `apply.sh`. `verify.sh` reads `com.apple.keyboard.preferences IsMixmojiSuggestionsEnabled` (expects `false`).
- **By hand:** Not found in System Settings.
- **Basis:** INFERENCE. The value is a fact. What the key controls is inferred from its name.
- **Work profile:** built-in setting.

### Input menu in the menu bar

The flag icon that shows and switches the input source.

- **On this Mac:** Hidden (normal with a single input source)
- **By script:** not written by `apply.sh`. `verify.sh` reads `com.apple.TextInputMenu visible` (expects `false`).
- **By hand:** System Settings > Keyboard > Text Input > Edit > Show Input menu in menu bar.
- **Basis:** FACT, read from this Mac.
- **Work profile:** built-in setting.

## Left at the macOS default

These have no stored value on this Mac, so whatever macOS does out of the box applies:

- **Function keys:** the top row controls brightness, volume and media. Hold Fn for F1 to F12.
- **Holding a letter:** shows the accent picker instead of repeating the letter.
- **Autocorrect, smart quotes and smart dashes:** macOS defaults.
- **Keyboard shortcuts:** no custom shortcuts and no per-app menu shortcuts. Apart from the input source shortcut above, the full shortcut list is identical to a snapshot taken on the day the Mac was first set up.
- **Text replacements:** only the one macOS ships (`omw`).
