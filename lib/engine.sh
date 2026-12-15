#!/bin/bash
# Shared engine for apply.sh and verify.sh.
# Works with the bash 3.2 that ships with macOS. No external dependencies.

set -u

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SETTINGS_TSV="$ROOT/settings/defaults.tsv"
APPS_TSV="$ROOT/apps/apps.tsv"

MODE="verify"        # verify | apply
DRY_RUN=0
PROFILE="personal"   # personal | work
ALLOW_THIRD=0        # work profile: also handle third-party items
ALLOW_ADMIN=0        # work profile: also handle items that need admin rights
ALLOW_EXT=0          # work profile: also handle the optional extensions
MINIMAL=0            # only the items marked for the short version

ALL_SECTIONS="keyboard clipboard trackpad windows finder terminal vorssaint apps power other"

N_OK=0; N_DIFF=0; N_SKIP=0; N_INFO=0; N_SET=0; N_WOULD=0; N_MANUAL=0; N_FAIL=0
RESTARTS=""

# Per-machine values that are deliberately not stored in this repository.
PROMPT_LABEL="mac"
COMPUTER_FALLBACK="This Mac"
if [ -f "$ROOT/local.conf" ]; then
  # shellcheck disable=SC1091
  . "$ROOT/local.conf"
fi
# Both names are pasted into config files, so keep them to plain characters.
case "$PROMPT_LABEL" in
  ""|*[!A-Za-z0-9\ ._-]*) echo "local.conf: PROMPT_LABEL may only use letters, digits, spaces, dots, dashes and underscores." >&2; exit 2 ;;
esac
case "$COMPUTER_FALLBACK" in
  ""|*[!A-Za-z0-9\ .\'_-]*) echo "local.conf: COMPUTER_FALLBACK may only use letters, digits, spaces, apostrophes, dots, dashes and underscores." >&2; exit 2 ;;
esac

if [ -t 1 ]; then
  C_OK=$'\033[32m'; C_BAD=$'\033[31m'; C_DIM=$'\033[2m'; C_WARN=$'\033[33m'; C_B=$'\033[1m'; C_0=$'\033[0m'
else
  C_OK=""; C_BAD=""; C_DIM=""; C_WARN=""; C_B=""; C_0=""
fi

section_title() {
  case "$1" in
    keyboard)  echo "Keyboard and input" ;;
    clipboard) echo "Clipboard and screenshots" ;;
    trackpad)  echo "Trackpad and mouse" ;;
    windows)   echo "Windows, Dock and appearance" ;;
    finder)    echo "Finder and menu bar" ;;
    terminal)  echo "Terminal, shell and editor" ;;
    vorssaint) echo "Vorssaint" ;;
    apps)      echo "Apps and command line tools" ;;
    power)     echo "Power and sleep" ;;
    other)     echo "Everything else" ;;
    *)         echo "$1" ;;
  esac
}

is_section() {
  local s
  for s in $ALL_SECTIONS; do [ "$s" = "$1" ] && return 0; done
  return 1
}

# ---------------------------------------------------------------- output

row() { # status colour label expected actual [note]
  local status="$1" colour="$2" label="$3" expected="$4" actual="$5" note="${6:-}"
  printf '%s%-7s%s %-52s expected: %-20s actual: %s\n' "$colour" "$status" "$C_0" "$label" "$expected" "$actual"
  [ -n "$note" ] && printf '        %s%s%s\n' "$C_DIM" "$note" "$C_0"
  return 0
}

# ---------------------------------------------------------------- gating

# Returns 0 when the current profile and flags allow touching an item with this tag.
tag_allowed() {
  local tag="$1"
  [ "$PROFILE" = "personal" ] && return 0
  case "$tag" in
    builtin)       return 0 ;;
    third-party)   [ "$ALLOW_THIRD" -eq 1 ] && return 0 ;;
    admin)         [ "$ALLOW_ADMIN" -eq 1 ] && return 0 ;;
    extension)     [ "$ALLOW_EXT" -eq 1 ] && return 0 ;;
    personal-only) return 1 ;;
  esac
  return 1
}

tag_skip_reason() {
  case "$1" in
    third-party)   echo "third-party: check policy first, then rerun with --third-party" ;;
    admin)         echo "needs admin rights: rerun with --admin if you have them and policy allows" ;;
    extension)     echo "optional extension: rerun with --extensions if you want it and policy allows" ;;
    personal-only) echo "personal only: never on a work machine" ;;
    *)             echo "not in this profile" ;;
  esac
}

guard_blocked() { # guard string such as quit:Vorssaint ; prints reason and returns 0 when blocked
  local guard="$1"
  case "$guard" in
    quit:*)
      local app="${guard#quit:}"
      if pgrep -x "$app" >/dev/null 2>&1; then
        echo "quit $app first: it holds its settings in memory and would overwrite the change"
        return 0
      fi ;;
  esac
  return 1
}

want_restart() { # remember that a process needs a restart for changes to show
  local target="$1"
  [ "$target" = "-" ] && return 0
  case " $RESTARTS " in *" $target "*) ;; *) RESTARTS="$RESTARTS $target" ;; esac
}

# Ask before anything that needs sudo. Returns 0 only on an explicit yes.
confirm_sudo() {
  local why="$1" answer=""
  echo
  echo "${C_WARN}This step needs sudo (administrator password).${C_0}"
  echo "  Why: $why"
  if [ ! -t 0 ]; then
    echo "  Not running in a terminal, so it is skipped."
    return 1
  fi
  printf '  Run it now? [y/N] '
  read -r answer
  case "$answer" in y|Y|yes|YES) return 0 ;; esac
  return 1
}

# ---------------------------------------------------------------- defaults

read_default() { # scope domain key  -> prints value or <unset>
  local scope="$1" domain="$2" key="$3" out
  if [ "$scope" = "host" ]; then
    out=$(defaults -currentHost read "$domain" "$key" 2>/dev/null) || { echo "<unset>"; return 0; }
  else
    out=$(defaults read "$domain" "$key" 2>/dev/null) || { echo "<unset>"; return 0; }
  fi
  echo "$out"
}

normalise() { # type value
  local type="$1" value="$2"
  case "$type" in
    bool)
      case "$value" in 1|true|TRUE|YES|yes) echo "true" ;; 0|false|FALSE|NO|no) echo "false" ;; *) echo "$value" ;; esac ;;
    *) echo "$value" ;;
  esac
}

values_match() { # type expected actual
  local type="$1" expected="$2" actual="$3"
  [ "$actual" = "<unset>" ] && return 1
  case "$type" in
    float)
      awk -v a="$expected" -v b="$actual" 'BEGIN { d = a - b; if (d < 0) d = -d; exit (d < 0.0005) ? 0 : 1 }' ;;
    bool)
      [ "$(normalise bool "$expected")" = "$(normalise bool "$actual")" ] ;;
    *)
      [ "$expected" = "$actual" ] ;;
  esac
}

write_default() { # scope domain key type value
  local scope="$1" domain="$2" key="$3" type="$4" value="$5"
  if [ "$scope" = "host" ]; then
    defaults -currentHost write "$domain" "$key" "-$type" "$value"
  else
    defaults write "$domain" "$key" "-$type" "$value"
  fi
}

# One row of settings/defaults.tsv.
defaults_row() {
  local tag="$1" scope="$2" domain="$3" key="$4" type="$5" value="$6" mode="$7" restart="$8" guard="$9" label="${10}"
  local actual expected shown reason
  actual=$(read_default "$scope" "$domain" "$key")
  expected=$(normalise "$type" "$value")
  shown=$(normalise "$type" "$actual")

  if ! tag_allowed "$tag"; then
    row "SKIP" "$C_DIM" "$label" "$expected" "$shown" "$(tag_skip_reason "$tag")"
    N_SKIP=$((N_SKIP + 1)); return 0
  fi

  if values_match "$type" "$value" "$actual"; then
    row "OK" "$C_OK" "$label" "$expected" "$shown"
    N_OK=$((N_OK + 1)); return 0
  fi

  if [ "$MODE" = "verify" ]; then
    row "DIFF" "$C_BAD" "$label" "$expected" "$shown"
    N_DIFF=$((N_DIFF + 1)); return 0
  fi

  # Rows tagged admin are never written from the table: anything that needs
  # admin rights goes through an item that says what it will run and asks first.
  if [ "$mode" = "check" ] || [ "$tag" = "admin" ]; then
    row "MANUAL" "$C_WARN" "$label" "$expected" "$shown" "not set by script: see the page for this area"
    N_MANUAL=$((N_MANUAL + 1)); return 0
  fi

  if reason=$(guard_blocked "$guard"); then
    row "SKIP" "$C_WARN" "$label" "$expected" "$shown" "$reason"
    N_SKIP=$((N_SKIP + 1)); return 0
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    row "WOULD" "$C_WARN" "$label" "$expected" "$shown" "would run: defaults$([ "$scope" = host ] && echo ' -currentHost') write $(printf '%q %q -%s %q' "$domain" "$key" "$type" "$value")"
    N_WOULD=$((N_WOULD + 1)); return 0
  fi

  if write_default "$scope" "$domain" "$key" "$type" "$value"; then
    # Read it back: a setting locked by a management profile accepts the write and keeps its own value.
    actual=$(read_default "$scope" "$domain" "$key")
    if values_match "$type" "$value" "$actual"; then
      row "SET" "$C_OK" "$label" "$expected" "$(normalise "$type" "$actual")"
      N_SET=$((N_SET + 1)); want_restart "$restart"
    else
      row "FAILED" "$C_BAD" "$label" "$expected" "$(normalise "$type" "$actual")" "the write did not take effect: the setting is locked (for example by a management profile) or ignored"
      N_FAIL=$((N_FAIL + 1))
    fi
  else
    row "FAILED" "$C_BAD" "$label" "$expected" "$shown"
    N_FAIL=$((N_FAIL + 1))
  fi
}

run_defaults_rows() { # section
  local want="$1" section tag scope domain key type value mode minimal restart guard label
  [ -f "$SETTINGS_TSV" ] || { echo "missing $SETTINGS_TSV" >&2; return 1; }
  # The table is read on file descriptor 3 so that nothing run inside the loop can swallow it from stdin.
  while IFS=$'\t' read -r section tag scope domain key type value mode minimal restart guard label <&3; do
    case "$section" in ""|\#*|section) continue ;; esac
    [ "$section" = "$want" ] || continue
    [ "$MINIMAL" -eq 1 ] && [ "$minimal" != "yes" ] && continue
    defaults_row "$tag" "$scope" "$domain" "$key" "$type" "$value" "$mode" "$restart" "$guard" "$label"
  done 3< "$SETTINGS_TSV"
}

# ---------------------------------------------------------------- custom items

# item TAG MODE MINIMAL LABEL CHECK_FN FIX_FN [HINT]
#   CHECK_FN sets EXPECTED and ACTUAL; returns 0 match, 1 differs, 2 cannot tell.
#   MODE: set (apply may run FIX_FN), check (never changed by script), info (reported only).
#   FIX_FN returns 0 done, 1 failed, 3 declined or skipped.
item() {
  local tag="$1" mode="$2" minimal="$3" label="$4" check_fn="$5" fix_fn="$6" hint="${7:-}"
  local rc
  [ "$MINIMAL" -eq 1 ] && [ "$minimal" != "yes" ] && return 0
  EXPECTED=""; ACTUAL=""
  "$check_fn"; rc=$?

  if ! tag_allowed "$tag"; then
    row "SKIP" "$C_DIM" "$label" "$EXPECTED" "$ACTUAL" "$(tag_skip_reason "$tag")"
    N_SKIP=$((N_SKIP + 1)); return 0
  fi
  if [ "$mode" = "info" ] || [ "$rc" -eq 2 ]; then
    row "INFO" "$C_DIM" "$label" "$EXPECTED" "$ACTUAL" "$hint"
    N_INFO=$((N_INFO + 1)); return 0
  fi
  if [ "$rc" -eq 0 ]; then
    row "OK" "$C_OK" "$label" "$EXPECTED" "$ACTUAL"
    N_OK=$((N_OK + 1)); return 0
  fi
  if [ "$MODE" = "verify" ]; then
    if [ "$mode" = "check" ]; then row "DIFF" "$C_BAD" "$label" "$EXPECTED" "$ACTUAL" "$hint"
    else row "DIFF" "$C_BAD" "$label" "$EXPECTED" "$ACTUAL"; fi
    N_DIFF=$((N_DIFF + 1)); return 0
  fi
  if [ "$mode" = "check" ]; then
    row "MANUAL" "$C_WARN" "$label" "$EXPECTED" "$ACTUAL" "$hint"
    N_MANUAL=$((N_MANUAL + 1)); return 0
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    row "WOULD" "$C_WARN" "$label" "$EXPECTED" "$ACTUAL" "$hint"
    N_WOULD=$((N_WOULD + 1)); return 0
  fi
  "$fix_fn"; rc=$?
  case "$rc" in
    0) # Check again: only count it as changed if it now matches (or cannot be read back).
       "$check_fn"; rc=$?
       if [ "$rc" -eq 1 ]; then
         row "FAILED" "$C_BAD" "$label" "$EXPECTED" "$ACTUAL" "the step ran but the value still differs"; N_FAIL=$((N_FAIL + 1))
       else
         row "SET" "$C_OK" "$label" "$EXPECTED" "$ACTUAL"; N_SET=$((N_SET + 1))
       fi ;;
    3) row "SKIP" "$C_WARN" "$label" "$EXPECTED" "$ACTUAL" "skipped"; N_SKIP=$((N_SKIP + 1)) ;;
    *) row "FAILED" "$C_BAD" "$label" "$EXPECTED" "$ACTUAL"; N_FAIL=$((N_FAIL + 1)) ;;
  esac
}

no_fix() { return 3; }

# ---------------------------------------------------------------- config files

escape_single_quotes() { printf '%s' "$1" | sed "s/'/\\\\'/g"; }

# Print a repository file with the per-machine tokens filled in.
render_file() {
  local src="$1" content fallback
  content=$(cat "$src"; printf 'x'); content="${content%x}"
  fallback=$(escape_single_quotes "$COMPUTER_FALLBACK")
  content="${content//@@HOME@@/$HOME}"
  content="${content//@@PROMPT_LABEL@@/$PROMPT_LABEL}"
  content="${content//@@COMPUTER_FALLBACK@@/$fallback}"
  printf '%s' "$content"
}

# Lines that matter: drop blank lines and comment-only lines so that comments
# in this repository can differ from the comments on a given Mac.
strip_comments() { grep -v -E '^[[:space:]]*(#.*)?$' || true; }

# Some tools (security agents, installers) add their own blocks to shell files,
# fenced by "# <name>-start" and "# <name>-end" comment lines. These helpers let
# install_file keep those blocks and file_state ignore them.
MANAGED_START='^# [A-Za-z0-9._-]+-start$'
MANAGED_END='^# [A-Za-z0-9._-]+-end$'
managed_blocks()         { awk -v s="$MANAGED_START" -v e="$MANAGED_END" '$0 ~ s {b=1} b {print} $0 ~ e {b=0}' "$1"; }
without_managed_blocks() { awk -v s="$MANAGED_START" -v e="$MANAGED_END" '$0 ~ s {b=1} !b {print} $0 ~ e {b=0}'; }

# file_state SRC DEST HOW  (HOW: lines = ignore comments and blank lines, exact = byte for byte)
file_state() {
  local src="$1" dest="$2" how="$3"
  EXPECTED="same as ${src#"$ROOT"/}"
  if [ ! -e "$dest" ]; then ACTUAL="missing"; return 1; fi
  if [ "$how" = "exact" ]; then
    if render_file "$src" | cmp -s - "$dest"; then ACTUAL="same"; return 0; fi
  else
    if [ "$(render_file "$src" | strip_comments)" = "$(without_managed_blocks < "$dest" | strip_comments)" ]; then ACTUAL="same"; return 0; fi
  fi
  ACTUAL="differs"; return 1
}

install_file() { # SRC DEST  (keeps any blocks other tools manage in DEST)
  local src="$1" dest="$2" blocks=""
  mkdir -p "$(dirname "$dest")" || return 1
  if [ -e "$dest" ]; then
    cp -p "$dest" "$dest.bak-$(date +%Y%m%d-%H%M%S)" || return 1
    blocks=$(managed_blocks "$dest")
  fi
  render_file "$src" > "$dest" || return 1
  if [ -n "$blocks" ]; then
    printf '\n%s\n' "$blocks" >> "$dest"
  fi
}

# ---------------------------------------------------------------- summary

finish() {
  local target answer
  echo
  if [ "$MODE" = "verify" ]; then
    echo "${C_B}Result:${C_0} $N_OK match, $N_DIFF differ, $N_SKIP skipped, $N_INFO for information."
    if [ "$N_DIFF" -eq 0 ]; then echo "Every checked setting matches."; else echo "$N_DIFF setting(s) differ from the record."; fi
    [ "$N_DIFF" -eq 0 ]; return
  fi
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "${C_B}Dry run:${C_0} $N_OK already as recorded, $N_WOULD would change, $N_MANUAL need a manual step, $N_SKIP skipped, $N_INFO for information."
    if [ "$N_WOULD" -eq 0 ] && [ "$N_MANUAL" -eq 0 ]; then echo "Nothing to change."; fi
    echo "Nothing was changed, nothing was restarted."
    return 0
  fi
  echo "${C_B}Applied:${C_0} $N_SET changed, $N_OK already as recorded, $N_MANUAL need a manual step, $N_SKIP skipped, $N_FAIL failed."
  for target in $RESTARTS; do
    answer=""
    if [ -t 0 ]; then
      printf '%s must restart for the changes to show. Restart it now? [y/N] ' "$target"
      read -r answer
    fi
    case "$answer" in
      y|Y|yes|YES) killall "$target" 2>/dev/null && echo "  restarted $target" ;;
      *) echo "  not restarted. Later: killall $target (or log out and back in)" ;;
    esac
  done
  [ "$N_FAIL" -eq 0 ]
}

# ---------------------------------------------------------------- argument parsing

usage() {
  local name
  name=$(basename "$0")
  cat <<EOF
Usage: ./$name [options] [section ...]

Sections (default: all, in this order):
  $ALL_SECTIONS

Options:
  --profile personal|work   personal: everything (default). work: built-in settings only,
                            unless the flags below are given.
  --third-party             work profile: also handle third-party apps and their settings
  --admin                   work profile: also handle items that need admin rights
  --extensions              work profile: also handle the optional extensions (see docs/07-apps.md)
  --minimal                 only the short version (see minimal/README.md)
  --list                    list the sections and stop
EOF
  if [ "$name" = "apply.sh" ]; then
    cat <<EOF
  --dry-run                 print what would change and change nothing

apply.sh says so before any step that needs sudo and asks first.
It never restarts anything without asking, and never in a dry run.
EOF
  fi
}

SECTIONS=""
parse_args() {
  while [ $# -gt 0 ]; do
    case "$1" in
      --dry-run) DRY_RUN=1 ;;
      --profile) shift; PROFILE="${1:-}" ;;
      --profile=*) PROFILE="${1#--profile=}" ;;
      --third-party) ALLOW_THIRD=1 ;;
      --admin) ALLOW_ADMIN=1 ;;
      --extensions) ALLOW_EXT=1 ;;
      --minimal) MINIMAL=1 ;;
      --list) for s in $ALL_SECTIONS; do printf '%-10s %s\n' "$s" "$(section_title "$s")"; done; exit 0 ;;
      -h|--help) usage; exit 0 ;;
      -*) echo "unknown option: $1" >&2; usage >&2; exit 2 ;;
      *) if is_section "$1"; then SECTIONS="$SECTIONS $1"; else echo "unknown section: $1" >&2; usage >&2; exit 2; fi ;;
    esac
    shift
  done
  case "$PROFILE" in personal|work) ;; *) echo "unknown profile: $PROFILE" >&2; exit 2 ;; esac
  [ -n "$SECTIONS" ] || SECTIONS="$ALL_SECTIONS"
  if [ "$(uname -s)" != "Darwin" ]; then echo "This only runs on macOS." >&2; exit 2; fi
}

run_sections() {
  local s
  for s in $SECTIONS; do
    echo
    echo "${C_B}== $(section_title "$s") ==${C_0}"
    run_defaults_rows "$s"
    "items_$s"
  done
}
