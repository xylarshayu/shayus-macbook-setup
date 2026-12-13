# Selected portable helpers; no WSL paths, installers, runtime switching or services.
alias cls='clear'
alias ll='ls -lah'
alias gs='git status'
alias py='python3'
alias my-pc='neofetch'
alias this-pc='neofetch'

mkcd() {
  if (( $# != 1 )); then
    print -u2 -- 'Usage: mkcd DIRECTORY'
    return 2
  fi
  command mkdir -p -- "$1" && builtin cd -- "$1"
}

# Original Xylar artwork, with live macOS data gathered only when requested.
neofetch() {
  emulate -L zsh
  setopt extendedglob
  zmodload zsh/datetime
  local root="$HOME/.config/xylar-shell"
  local -a logo hardware os_lines info
  local computer os_version='unknown' os_build='unknown' key value
  local boot_seconds=0 elapsed=0 days=0 hours=0 minutes=0
  local cpu model memory kernel uptime_text row visible padding detail
  local cyan=$'\e[38;5;117m' gold=$'\e[38;5;178m' reset=$'\e[0m'

  if [[ ! -r "$root/logo.ansi" ]]; then
    print -u2 -- "Missing artwork: $root/logo.ansi"
    return 1
  fi
  logo=("${(@f)$(< "$root/logo.ansi")}")
  hardware=("${(@f)$(/usr/sbin/sysctl -n machdep.cpu.brand_string hw.model hw.memsize kern.boottime kern.osrelease 2>/dev/null)}")
  cpu=${hardware[1]:-Apple Silicon}
  model=${hardware[2]:-Mac}
  memory=$(( ${hardware[3]:-0} / 1073741824 ))
  kernel=${hardware[5]:-unknown}
  if [[ ${hardware[4]} =~ 'sec = ([0-9]+)' ]]; then
    boot_seconds=$match[1]
    elapsed=$(( EPOCHSECONDS - boot_seconds ))
    days=$(( elapsed / 86400 ))
    hours=$(( elapsed / 3600 % 24 ))
    minutes=$(( elapsed / 60 % 60 ))
  fi
  uptime_text="${days}d ${hours}h ${minutes}m"
  computer=$(/usr/sbin/scutil --get ComputerName 2>/dev/null)
  computer=${computer:-@@COMPUTER_FALLBACK@@}
  os_lines=("${(@f)$(/usr/bin/sw_vers)}")
  for row in "${os_lines[@]}"; do
    key=${row%%:*}
    value=${row#*:}
    value=${value##[[:space:]]#}
    case $key in
      ProductVersion) os_version=$value ;;
      BuildVersion) os_build=$value ;;
    esac
  done
  info=(
    "${cyan}Xylar -> ${gold}${computer}${reset}"
    ''
    "${cyan}System:${reset} macOS ${os_version} (${os_build})"
    "${cyan}Chip:${reset} ${cpu} · ${memory} GiB"
    "${cyan}Model:${reset} ${model}"
    "${cyan}Kernel:${reset} Darwin ${kernel}"
    "${cyan}Shell:${reset} zsh ${ZSH_VERSION} · Starship"
    "${cyan}Uptime:${reset} ${uptime_text}"
  )
  print
  if (( ${COLUMNS:-80} >= 110 )); then
    local i=1 index=0
    for row in "${logo[@]}"; do
      visible=${row//$'\e'\[[0-9\;]#m/}
      padding=$(( 52 - ${#visible} ))
      (( padding < 1 )) && padding=1
      # Align details with the centre of the original 24-line logo.
      index=$(( i - 6 ))
      detail=''
      (( index >= 1 && index <= ${#info} )) && detail=${info[index]}
      printf '%s%s%*s%s\n' "$row" "$reset" "$padding" '' "$detail"
      (( i++ ))
    done
  else
    # Keep the artwork intact in narrow windows; put details beneath it.
    for row in "${logo[@]}"; do
      printf '%s%s\n' "$row" "$reset"
    done
    print
    printf '%s\n' "${info[@]}"
  fi
  printf '%s\n' "$reset"
}

xylarpurple() { command cat "$HOME/.config/xylar-shell/logo.ansi"; printf '\e[0m'; }
