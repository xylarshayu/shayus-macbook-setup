#!/bin/bash
# Settings that are not a single `defaults` key: input sources, shortcuts,
# config files, apps, power management and a few read-only checks.
# Each check sets EXPECTED and ACTUAL and returns 0 (match), 1 (differs) or 2 (cannot tell).

XS="$HOME/.config/xylar-shell"
GHOSTTY_DIR="$HOME/Library/Application Support/com.mitchellh.ghostty"
SERVICES_DIR="$HOME/Library/Services"

# ---------------------------------------------------------------- keyboard

chk_input_source() {
  local sources
  EXPECTED="ABC - Extended, no ABC - India"
  sources=$(defaults read com.apple.HIToolbox AppleEnabledInputSources 2>/dev/null) || { ACTUAL="<cannot read>"; return 2; }
  ACTUAL=$(printf '%s\n' "$sources" | sed -n 's/.*"KeyboardLayout Name" = \(.*\);/\1/p' | tr -d '"' | paste -sd, - | sed 's/,/, /g')
  [ -n "$ACTUAL" ] || ACTUAL="<none listed>"
  printf '%s\n' "$sources" | grep -q '"KeyboardLayout Name" = "US Extended"' || return 1
  printf '%s\n' "$sources" | grep -q 'India' && return 1
  ACTUAL="ABC - Extended, no ABC - India"
  return 0
}

chk_no_remap() {
  EXPECTED="none"
  ACTUAL=$(hidutil property --get UserKeyMapping 2>/dev/null | tr -d '[:space:]')
  case "$ACTUAL" in "(null)"|"()"|"") ACTUAL="none"; return 0 ;; esac
  ACTUAL="a key remap is active"; return 1
}

hotkey_enabled() { # id -> true | false | <unset>
  local out
  out=$(defaults export com.apple.symbolichotkeys - 2>/dev/null | plutil -extract "AppleSymbolicHotKeys.$1.enabled" raw -o - - 2>/dev/null) || { echo "<unset>"; return 0; }
  normalise bool "$out"
}
chk_hotkey_60() { EXPECTED="false"; ACTUAL=$(hotkey_enabled 60); [ "$ACTUAL" = "$EXPECTED" ]; }
chk_hotkey_61() { EXPECTED="true";  ACTUAL=$(hotkey_enabled 61); [ "$ACTUAL" = "$EXPECTED" ]; }

items_keyboard() {
  item builtin check yes "Input source (the tilde key fix)" chk_input_source no_fix \
    "System Settings > Keyboard > Text Input > Edit: add ABC - Extended, remove ABC - India"
  item builtin check yes "No key remapping in use" chk_no_remap no_fix \
    "this setup uses no hidutil remap and no custom layout: the tilde key comes from the input source"
  [ "$MINIMAL" -eq 1 ] && return 0
  item builtin check no "Shortcut: previous input source (Control+Space)" chk_hotkey_60 no_fix \
    "System Settings > Keyboard > Keyboard Shortcuts > Input Sources"
  item builtin check no "Shortcut: next input source (Control+Option+Space)" chk_hotkey_61 no_fix \
    "System Settings > Keyboard > Keyboard Shortcuts > Input Sources"
}

# ---------------------------------------------------------------- clipboard, trackpad

items_clipboard() { :; }
items_trackpad() { :; }

# ---------------------------------------------------------------- windows

chk_dock_apps() {
  EXPECTED="System Settings, Ghostty, T3 Code (Beta)"
  ACTUAL=$(defaults read com.apple.dock persistent-apps 2>/dev/null | sed -n 's/.*"file-label" = \(.*\);/\1/p' | tr -d '"' | paste -sd, - | sed 's/,/, /g')
  [ -n "$ACTUAL" ] || ACTUAL="<empty>"
  return 2
}

items_windows() {
  [ "$MINIMAL" -eq 1 ] && return 0
  item builtin info no "Apps kept in the Dock" chk_dock_apps no_fix \
    "set by hand: drag an app out of the Dock to remove it, drag it in to keep it (T3 Code is an optional extension)"
}

# ---------------------------------------------------------------- finder

chk_desktop_icon_size() {
  EXPECTED="32"
  ACTUAL=$(defaults export com.apple.finder - 2>/dev/null | plutil -extract DesktopViewSettings.IconViewSettings.iconSize raw -o - - 2>/dev/null) || { ACTUAL="<unset>"; return 1; }
  ACTUAL=${ACTUAL%.*}
  [ "$ACTUAL" = "32" ]
}

workflow_state() { # name
  local src="$ROOT/files/services/$1.workflow" dest="$SERVICES_DIR/$1.workflow"
  EXPECTED="installed, same as files/services"
  if [ ! -d "$dest" ]; then ACTUAL="missing"; return 1; fi
  if cmp -s "$src/Contents/document.wflow" "$dest/Contents/document.wflow" &&
     cmp -s "$src/Contents/Info.plist" "$dest/Contents/Info.plist"; then
    ACTUAL="installed, same as files/services"; return 0
  fi
  ACTUAL="installed, differs"; return 1
}
workflow_install() { # name
  local src="$ROOT/files/services/$1.workflow" dest="$SERVICES_DIR/$1.workflow"
  mkdir -p "$SERVICES_DIR" || return 1
  if [ -d "$dest" ]; then mv "$dest" "$dest.bak-$(date +%Y%m%d-%H%M%S)" || return 1; fi
  cp -R "$src" "$dest"
}
chk_wf_copy_path() { workflow_state "Copy Path"; }
fix_wf_copy_path() { workflow_install "Copy Path"; }
chk_wf_open_zed()  { workflow_state "Open in Zed"; }
fix_wf_open_zed()  { workflow_install "Open in Zed"; }

items_finder() {
  item builtin set yes "Finder Quick Action: Copy Path" chk_wf_copy_path fix_wf_copy_path \
    "would copy files/services/Copy Path.workflow to ~/Library/Services"
  [ "$MINIMAL" -eq 1 ] && return 0
  item third-party set no "Finder Quick Action: Open in Zed" chk_wf_open_zed fix_wf_open_zed \
    "would copy files/services/Open in Zed.workflow to ~/Library/Services"
  item builtin check no "Desktop icon size" chk_desktop_icon_size no_fix \
    "Finder: click the desktop, View > Show View Options > Icon size"
}

# ---------------------------------------------------------------- terminal, shell, editor

watermark_path() { echo "$XS/backgrounds/shayu-outline.png"; }

# The Ghostty config is the core file plus, when the watermark image is present, the watermark block.
ghostty_expected() {
  render_file "$ROOT/files/ghostty/config.ghostty"
  if [ -f "$(watermark_path)" ]; then
    printf '\n'
    render_file "$ROOT/files/ghostty/watermark.ghostty"
  fi
}
chk_ghostty() {
  local dest="$GHOSTTY_DIR/config.ghostty"
  EXPECTED="same as files/ghostty"
  [ -e "$dest" ] || { ACTUAL="missing"; return 1; }
  if [ "$(ghostty_expected | strip_comments)" = "$(strip_comments < "$dest")" ]; then ACTUAL="same as files/ghostty"; return 0; fi
  ACTUAL="differs"; return 1
}
fix_ghostty() {
  local dest="$GHOSTTY_DIR/config.ghostty"
  mkdir -p "$GHOSTTY_DIR" || return 1
  [ -e "$dest" ] && { cp -p "$dest" "$dest.bak-$(date +%Y%m%d-%H%M%S)" || return 1; }
  ghostty_expected > "$dest"
}

chk_zprofile()    { file_state "$ROOT/files/shell/zprofile" "$HOME/.zprofile" lines; }
fix_zprofile()    { install_file "$ROOT/files/shell/zprofile" "$HOME/.zprofile"; }
chk_zshrc()       { file_state "$ROOT/files/shell/zshrc" "$HOME/.zshrc" lines; }
fix_zshrc()       { install_file "$ROOT/files/shell/zshrc" "$HOME/.zshrc"; }
chk_interactive() { file_state "$ROOT/files/shell/interactive.zsh" "$XS/interactive.zsh" lines; }
fix_interactive() { install_file "$ROOT/files/shell/interactive.zsh" "$XS/interactive.zsh"; }
chk_logo()        { file_state "$ROOT/files/shell/logo.ansi" "$XS/logo.ansi" exact; }
fix_logo()        { install_file "$ROOT/files/shell/logo.ansi" "$XS/logo.ansi"; }
chk_starship()    { file_state "$ROOT/files/shell/starship.toml" "$HOME/.config/starship.toml" lines; }
fix_starship()    { install_file "$ROOT/files/shell/starship.toml" "$HOME/.config/starship.toml"; }
chk_zed()         { file_state "$ROOT/files/zed/settings.json" "$HOME/.config/zed/settings.json" exact; }
fix_zed()         { install_file "$ROOT/files/zed/settings.json" "$HOME/.config/zed/settings.json"; }

# Claude Code keeps its settings in one JSON file that also holds things this repository does not manage
# (permissions, hooks). So these steps read and set single keys and leave every other key as it is.
CLAUDE_SETTINGS="$HOME/.claude/settings.json"
claude_get() { plutil -extract "$1" raw -o - "$CLAUDE_SETTINGS" 2>/dev/null; }
claude_fresh() { # true when there is no settings file yet, or it holds nothing
  [ ! -s "$CLAUDE_SETTINGS" ] || [ "$(tr -d '[:space:]' < "$CLAUDE_SETTINGS")" = "{}" ]
}
claude_prepare() { # keep a copy of the old file; start a new one from SEED when there is none
  local seed="$1"
  mkdir -p "$(dirname "$CLAUDE_SETTINGS")" || return 1
  if claude_fresh; then printf '%s\n' "$seed" > "$CLAUDE_SETTINGS"; return; fi
  cp -p "$CLAUDE_SETTINGS" "$CLAUDE_SETTINGS.bak-$(date +%Y%m%d-%H%M%S)"
}
claude_tidy() { plutil -convert json -r "$CLAUDE_SETTINGS"; }
chk_claude_compact() {
  EXPECTED="256000"
  if [ ! -e "$CLAUDE_SETTINGS" ]; then ACTUAL="no settings file"; return 1; fi
  ACTUAL=$(claude_get autoCompactWindow) || ACTUAL="<unset>"
  [ "$ACTUAL" = "$EXPECTED" ]
}
fix_claude_compact() {
  claude_prepare '{"autoCompactWindow":256000}' || return 1
  plutil -replace autoCompactWindow -integer 256000 "$CLAUDE_SETTINGS" && claude_tidy
}
chk_claude_attribution() {
  local commit pr url
  EXPECTED="commit and pull request text empty, session link off"
  if [ ! -e "$CLAUDE_SETTINGS" ]; then ACTUAL="no settings file"; return 1; fi
  if ! commit=$(claude_get attribution.commit) || ! pr=$(claude_get attribution.pr) || ! url=$(claude_get attribution.sessionUrl); then
    ACTUAL="not set: Claude Code adds its own credit"; return 1
  fi
  if [ -z "$commit" ] && [ -z "$pr" ] && [ "$url" = "false" ]; then ACTUAL="$EXPECTED"; return 0; fi
  ACTUAL="set to something else"; return 1
}
fix_claude_attribution() {
  claude_prepare '{"attribution":{}}' || return 1
  claude_get attribution >/dev/null || plutil -replace attribution -json '{}' "$CLAUDE_SETTINGS" || return 1
  plutil -replace attribution.commit -string "" "$CLAUDE_SETTINGS" &&
    plutil -replace attribution.pr -string "" "$CLAUDE_SETTINGS" &&
    plutil -replace attribution.sessionUrl -bool false "$CLAUDE_SETTINGS" && claude_tidy
}

chk_brew_share() {
  EXPECTED="755"
  [ -d /opt/homebrew/share ] || { ACTUAL="<no Homebrew yet>"; return 2; }
  ACTUAL=$(stat -f '%Lp' /opt/homebrew/share)
  [ "$ACTUAL" = "755" ]
}
fix_brew_share() { chmod go-w /opt/homebrew/share; }

chk_login_shell() {
  EXPECTED="/bin/zsh"
  ACTUAL=$(dscl . -read "/Users/$(id -un)" UserShell 2>/dev/null | awk '{print $2}')
  [ "$ACTUAL" = "$EXPECTED" ]
}

git_global() { git config --global --get "$1" 2>/dev/null || echo "<unset>"; }
chk_git_configonly() { EXPECTED="true"; ACTUAL=$(git_global user.useConfigOnly); [ "$ACTUAL" = "true" ]; }
# Keep a copy of the global git config before the first change to it in a run.
GIT_BACKED_UP=0
backup_gitconfig() {
  local f
  [ "$GIT_BACKED_UP" -eq 1 ] && return 0
  GIT_BACKED_UP=1
  for f in "$HOME/.gitconfig" "${XDG_CONFIG_HOME:-$HOME/.config}/git/config"; do
    if [ -f "$f" ]; then cp -p "$f" "$f.bak-$(date +%Y%m%d-%H%M%S)" || return 1; fi
  done
  return 0
}
fix_git_configonly() { backup_gitconfig && git config --global user.useConfigOnly true; }
chk_git_branch()     { EXPECTED="main"; ACTUAL=$(git_global init.defaultBranch); [ "$ACTUAL" = "main" ]; }
fix_git_branch()     { backup_gitconfig && git config --global init.defaultBranch main; }

chk_terminal_profile() {
  EXPECTED="Clear Dark"
  ACTUAL=$(read_default user com.apple.Terminal "Default Window Settings")
  [ "$ACTUAL" = "$EXPECTED" ]
}

items_terminal() {
  [ "$MINIMAL" -eq 1 ] && return 0
  item third-party set no "Ghostty config" chk_ghostty fix_ghostty \
    "would write ~/Library/Application Support/com.mitchellh.ghostty/config.ghostty (the old file is kept as a .bak copy)"
  item third-party set no "~/.zprofile" chk_zprofile fix_zprofile "would write ~/.zprofile (old file kept as .bak)"
  item third-party set no "~/.zshrc" chk_zshrc fix_zshrc "would write ~/.zshrc (old file kept as .bak)"
  item third-party set no "Shell helpers (interactive.zsh)" chk_interactive fix_interactive "would write ~/.config/xylar-shell/interactive.zsh"
  item third-party set no "Shell banner artwork (logo.ansi)" chk_logo fix_logo "would write ~/.config/xylar-shell/logo.ansi"
  item third-party set no "Starship prompt config" chk_starship fix_starship "would write ~/.config/starship.toml"
  item third-party set no "Homebrew share folder permissions" chk_brew_share fix_brew_share \
    "would run: chmod go-w /opt/homebrew/share (stops the zsh completion security warning)"
  item builtin check no "Login shell" chk_login_shell no_fix "chsh -s /bin/zsh"
  item third-party set no "Zed settings" chk_zed fix_zed "would write ~/.config/zed/settings.json"
  item extension set no "Claude Code: summarise the conversation at 256,000 tokens" chk_claude_compact fix_claude_compact \
    "would set autoCompactWindow to 256000 in ~/.claude/settings.json (other keys kept, old file kept as .bak)"
  item extension set no "Claude Code: no AI credit on commits and pull requests" chk_claude_attribution fix_claude_attribution \
    "would set attribution.commit and attribution.pr to empty and attribution.sessionUrl to false in ~/.claude/settings.json (other keys kept, old file kept as .bak)"
  item builtin set no "Git: no identity unless a folder sets one" chk_git_configonly fix_git_configonly \
    "would run: git config --global user.useConfigOnly true (the old config is kept as a .bak copy)"
  item builtin set no "Git: default branch name" chk_git_branch fix_git_branch \
    "would run: git config --global init.defaultBranch main (the old config is kept as a .bak copy)"
  item builtin check no "Terminal.app default profile" chk_terminal_profile no_fix \
    "Terminal > Settings > Profiles > Clear Dark > Default"
}

# ---------------------------------------------------------------- vorssaint

chk_vorssaint_installed() {
  EXPECTED="installed"
  if [ -d /Applications/Vorssaint.app ]; then ACTUAL="installed"; return 0; fi
  ACTUAL="missing"; return 1
}

items_vorssaint() {
  item third-party check no "Vorssaint app" chk_vorssaint_installed no_fix \
    "install it in the apps section (brew install --cask vorssaint), then grant its permissions by hand"
}

# ---------------------------------------------------------------- apps

BREW_FORMULAE=""; BREW_CASKS=""; BREW_LOADED=0
load_brew_lists() {
  [ "$BREW_LOADED" -eq 1 ] && return 0
  BREW_LOADED=1
  command -v brew >/dev/null 2>&1 || return 0
  BREW_FORMULAE=$(HOMEBREW_NO_AUTO_UPDATE=1 brew list --formula -1 2>/dev/null)
  BREW_CASKS=$(HOMEBREW_NO_AUTO_UPDATE=1 brew list --cask -1 2>/dev/null)
}

app_present() { # kind id path
  local kind="$1" id="$2" path="$3"
  case "$kind" in
    formula) printf '%s\n' "$BREW_FORMULAE" | grep -qx "$id" ;;
    cask)    printf '%s\n' "$BREW_CASKS" | grep -qx "$id" || { [ "$path" != "-" ] && [ -e "$path" ]; } ;;
    *)       [ "$path" != "-" ] && [ -e "$path" ] ;;
  esac
}

chk_homebrew() {
  EXPECTED="installed"
  if command -v brew >/dev/null 2>&1; then ACTUAL="installed"; return 0; fi
  ACTUAL="missing"; return 1
}
chk_clt() {
  EXPECTED="installed"
  if xcode-select -p >/dev/null 2>&1; then ACTUAL="installed"; return 0; fi
  ACTUAL="missing"; return 1
}

app_row() {
  local name="$1" kind="$2" id="$3" path="$4" need="$5" tag="$6"
  local label="$name ($need)" how
  case "$kind" in
    formula) how="brew install $id" ;;
    cask)    how="brew install --cask $id" ;;
    mas)     how="install from the App Store" ;;
    *)       how="install by hand: see docs/07-apps.md" ;;
  esac
  if ! tag_allowed "$tag"; then
    row "SKIP" "$C_DIM" "$label" "installed" "-" "$(tag_skip_reason "$tag")"
    N_SKIP=$((N_SKIP + 1)); return 0
  fi
  if app_present "$kind" "$id" "$path"; then
    row "OK" "$C_OK" "$label" "installed" "installed"; N_OK=$((N_OK + 1)); return 0
  fi
  if [ "$MODE" = "verify" ]; then
    row "DIFF" "$C_BAD" "$label" "installed" "missing" "$how"; N_DIFF=$((N_DIFF + 1)); return 0
  fi
  case "$kind" in
    formula|cask) ;;
    *) row "MANUAL" "$C_WARN" "$label" "installed" "missing" "$how"; N_MANUAL=$((N_MANUAL + 1)); return 0 ;;
  esac
  if [ "$DRY_RUN" -eq 1 ]; then
    row "WOULD" "$C_WARN" "$label" "installed" "missing" "would run: $how"; N_WOULD=$((N_WOULD + 1)); return 0
  fi
  if ! command -v brew >/dev/null 2>&1; then
    row "MANUAL" "$C_WARN" "$label" "installed" "missing" "install Homebrew first (docs/manual-steps.md), then rerun"
    N_MANUAL=$((N_MANUAL + 1)); return 0
  fi
  if [ "$kind" = "cask" ]; then
    HOMEBREW_NO_AUTO_UPDATE=1 brew install --cask "$id"
  else
    HOMEBREW_NO_AUTO_UPDATE=1 brew install "$id"
  fi
  if [ $? -eq 0 ]; then row "SET" "$C_OK" "$label" "installed" "installed"; N_SET=$((N_SET + 1))
  else row "FAILED" "$C_BAD" "$label" "installed" "missing"; N_FAIL=$((N_FAIL + 1)); fi
}

items_apps() {
  local name kind id path need tag minimal note
  [ "$MINIMAL" -eq 1 ] && return 0
  item third-party check no "Homebrew" chk_homebrew no_fix "install from https://brew.sh (docs/manual-steps.md)"
  item builtin check no "Xcode Command Line Tools" chk_clt no_fix "xcode-select --install (opens an installer window)"
  load_brew_lists
  # Read on file descriptor 3: `brew install` must not be able to read the table from stdin.
  while IFS=$'\t' read -r name kind id path need tag note <&3; do
    case "$name" in ""|\#*|name) continue ;; esac
    app_row "$name" "$kind" "$id" "$path" "$need" "$tag"
  done 3< "$APPS_TSV"
}

# ---------------------------------------------------------------- power

pmset_custom() { # source-heading key  e.g. "AC Power" sleep
  pmset -g custom 2>/dev/null | awk -v want="$1:" -v key="$2" '
    /^[A-Za-z].*:$/ { on = ($0 == want) }
    on && $1 == key { print $2; exit }'
}
chk_ac_sleep()      { EXPECTED="0"; ACTUAL=$(pmset_custom "AC Power" sleep); [ "$ACTUAL" = "0" ]; }
chk_ac_display()    { EXPECTED="0"; ACTUAL=$(pmset_custom "AC Power" displaysleep); [ "$ACTUAL" = "0" ]; }
chk_batt_sleep()    { EXPECTED="1"; ACTUAL=$(pmset_custom "Battery Power" sleep); [ "$ACTUAL" = "1" ]; }
chk_batt_display()  { EXPECTED="2"; ACTUAL=$(pmset_custom "Battery Power" displaysleep); [ "$ACTUAL" = "2" ]; }
fix_ac_sleep() {
  confirm_sudo "sudo pmset -c sleep 0  (on the power adapter, never sleep automatically)" || return 3
  sudo pmset -c sleep 0
}
fix_ac_display() {
  confirm_sudo "sudo pmset -c displaysleep 0  (on the power adapter, never turn the display off automatically)" || return 3
  sudo pmset -c displaysleep 0
}
chk_sleep_disabled() {
  EXPECTED="1"
  ACTUAL=$(pmset -g 2>/dev/null | awk '$1 == "SleepDisabled" { print $2 }')
  [ -n "$ACTUAL" ] || ACTUAL="0"
  [ "$ACTUAL" = "1" ]
}
chk_sudoers_rule() {
  EXPECTED="present"
  if [ -e /etc/sudoers.d/vorssaint-clamshell ]; then ACTUAL="present"; return 0; fi
  ACTUAL="absent"; return 1
}
chk_filevault() {
  EXPECTED="On"
  case "$(fdesetup status 2>/dev/null)" in
    *"FileVault is On"*) ACTUAL="On"; return 0 ;;
    *"FileVault is Off"*) ACTUAL="Off"; return 1 ;;
  esac
  ACTUAL="<cannot read>"; return 2
}

items_power() {
  [ "$MINIMAL" -eq 1 ] && return 0
  item admin set no "On power adapter: never sleep" chk_ac_sleep fix_ac_sleep \
    "needs sudo: sudo pmset -c sleep 0"
  item admin set no "On power adapter: display never turns off" chk_ac_display fix_ac_display \
    "needs sudo: sudo pmset -c displaysleep 0"
  item builtin check no "On battery: sleep after 1 minute idle" chk_batt_sleep no_fix "macOS default; System Settings > Battery"
  item builtin check no "On battery: display off after 2 minutes" chk_batt_display no_fix "macOS default; System Settings > Lock Screen"
  item admin check no "Sleep disabled system-wide (lid closed keeps running)" chk_sleep_disabled no_fix \
    "set by Vorssaint closed-lid support, not by this script: see docs/08-power-and-sleep.md"
  item admin check no "Vorssaint closed-lid sudoers rule" chk_sudoers_rule no_fix \
    "created by Vorssaint after you approve its prompt, not by this script"
  item builtin check no "FileVault disk encryption" chk_filevault no_fix "System Settings > Privacy & Security > FileVault"
}

# ---------------------------------------------------------------- everything else

safari_key() { # key expected
  local out
  EXPECTED="$2"
  out=$(defaults read com.apple.Safari "$1" 2>/dev/null) || { ACTUAL="<cannot read>"; return 2; }
  ACTUAL=$(normalise bool "$out")
  [ "$ACTUAL" = "$EXPECTED" ]
}
chk_safari_develop() { safari_key IncludeDevelopMenu true; }
chk_safari_jsae()    { safari_key AllowJavaScriptFromAppleEvents true; }

chk_wallpaper_aerial() {
  EXPECTED="installed"
  if [ -d /Applications/Aerial.app ]; then ACTUAL="installed"; return 0; fi
  ACTUAL="missing"; return 1
}
chk_language() {
  EXPECTED="en-IN / en_IN"
  ACTUAL="$(defaults read -g AppleLanguages 2>/dev/null | tr -d '()[:space:]"' | cut -d, -f1) / $(defaults read -g AppleLocale 2>/dev/null)"
  [ "$ACTUAL" = "$EXPECTED" ]
}

items_other() {
  [ "$MINIMAL" -eq 1 ] && return 0
  item builtin check no "Language and region" chk_language no_fix \
    "chosen in the setup assistant; System Settings > General > Language & Region"
  item builtin check no "Safari: Develop menu shown" chk_safari_develop no_fix \
    "Safari > Settings > Advanced > Show features for web developers"
  item personal-only check no "Safari: Allow JavaScript from Apple Events" chk_safari_jsae no_fix \
    "Safari > Settings > Developer. Lets scripts drive Safari: see docs/09-everything-else.md first"
  item third-party check no "Aerial (video wallpaper and screen saver)" chk_wallpaper_aerial no_fix \
    "brew install --cask aerial, then pick the wallpaper by hand"
}
