if [ -n "${ZSH_VERSION-}" ]; then
  : ${ZDOTDIR:=~}
  setopt no_global_rcs
  if [[ -o no_interactive ]]; then
    return
  fi
fi

typeset -gx GOPATH=$HOME/go

if [ -f "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi
