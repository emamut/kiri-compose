# Support `kiri compose` directly, falling back to `docker --context kiri compose`.
# Note: Kiri setup appends ~/.kiri/bin to PATH at the end of ~/.zshrc (after
# oh-my-zsh.sh), so we check the standard install locations as well as $commands.
if [[ -x "${commands[kiri]:A}" || -x "${HOME}/.kiri/bin/kiri" || -x "/Applications/Kiri.app/Contents/MacOS/kiri" ]]; then
  kccmd='kiri compose'
else
  kccmd='docker --context kiri compose'
fi

alias kco="$kccmd"
alias kcb="$kccmd build"
alias kcc="$kccmd config"
alias kce="$kccmd exec"
alias kcps="$kccmd ps"
alias kcrestart="$kccmd restart"
alias kcrm="$kccmd rm"
alias kcr="$kccmd run"
alias kcstop="$kccmd stop"
alias kcup="$kccmd up"
alias kcupb="$kccmd up --build"
alias kcupd="$kccmd up -d"
alias kcupdb="$kccmd up -d --build"
alias kcupw="$kccmd up --watch"
alias kcupwb="$kccmd up --watch --build"
alias kcdn="$kccmd down"
alias kcl="$kccmd logs"
alias kclf="$kccmd logs -f"
alias kclF="$kccmd logs -f --tail 0"
alias kcpull="$kccmd pull"
alias kcstart="$kccmd start"
alias kck="$kccmd kill"
alias kcv="$kccmd version"
alias kcsts="$kccmd stats"
alias kci="$kccmd images"

unset kccmd

# Ensure completions are registered even before ~/.zcompdump is regenerated.
if (( $+functions[compdef] )); then
  if [[ -z "${_comps[kiri]}" ]]; then
    autoload -Uz _kiri
    _comps[kiri]=_kiri
  fi
  if [[ -z "${_comps[kiri-compose]}" ]]; then
    autoload -Uz _kiri-compose
    _comps[kiri-compose]=_kiri-compose
  fi
fi
