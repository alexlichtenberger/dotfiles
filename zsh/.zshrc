
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
setopt MENU_COMPLETE

# Aliases
alias zshconfig="nvim ~/.zshrc"
alias zshreload="source ~/.zshrc"
alias dfconfig="cd ~/repos/dotfiles/ && nvim"
alias ll="ls -alhF --group-directories-first"
alias la="ls -A"
alias l="l -cF"
alias cd..="cd .."
alias :q="exit"

# make and enter a directory with one command
function mkcd() {
  mkdir $1
  cd $1
}

# use bat to view diffs
batdiff() {
    git diff --name-only --relative --diff-filter=d | xargs bat --diff
}

# overwrite the default to use ll instead of ls for <a+l>
bindkey -s "^[l" "ll^J"

# Prevent microsoft from spying too much:
export DOTNET_CLI_TELEMETRY_OPTOUT=1

# bun completions
[ -s "/home/alexlichtenberger/.bun/_bun" ] && source "/home/alexlichtenberger/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# thefuck
eval $(thefuck --alias)

# linuxbrew
if [[ -f /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -f /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
elif [[ -f /home/linuxbrew/.linuxbrew/bin/brew ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# Oh My Posh
eval "$(oh-my-posh init zsh --config ~/.config/oh-my-posh/i_miss_p10k.omp.json)"

# RUNTIME DIR FIX FOR WSL
if [[ "$OSTYPE" == linux* ]]; then
  if [[ $(grep -i Microsoft /proc/version) ]]; then
    export XDG_RUNTIME_DIR=/mnt/wslg/runtime-dir
  fi
fi

# GPG
export GPG_TTY=$(tty)

# zellij (not inside Herdr)
if [[ -z "$HC_TERMINAL_SOCKET" ]]; then
  eval "$(zellij setup --generate-auto-start zsh)"
fi

# Zoxide
eval "$(zoxide init zsh)"

# pnpm
if [[ -n "$XDG_DATA_HOME" ]]; then
  export PNPM_HOME="$XDG_DATA_HOME/pnpm"
elif [[ "$OSTYPE" == darwin* ]]; then
  export PNPM_HOME="$HOME/Library/pnpm"          # macOS
else
  export PNPM_HOME="$HOME/.local/share/pnpm"     # Linux/BSD
fi
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# Mise
eval "$(mise activate zsh)"

# if macos, use coreuitls instead of the crap it comes with.
if [[ "$OSTYPE" == darwin* ]]; then
  PATH="$(brew --prefix coreutils)/libexec/gnubin:$PATH"
fi

# SSH keychain setup
if [[ "$OSTYPE" == "darwin"* ]]; then
    : 
elif grep -qi microsoft /proc/version 2>/dev/null; then
    if command -v keychain >/dev/null 2>&1; then
        eval $(keychain --eval -q)
    fi
else
    if [ -z "$SSH_AUTH_SOCK" ] && command -v keychain >/dev/null 2>&1; then
        eval $(keychain --eval -q)
    fi
fi

# set editor to neovim
export EDITOR=nvim
export VISUAL=nvim
export PATH="$HOME/.local/bin:$PATH"

# Pi
export PATH="/Users/alexlichtenberger/.local/share/mise/installs/node/26.3.0/bin:$PATH"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/alexlichtenberger/.docker/completions $fpath)
autoload -Uz compinit
(( ${+_comps[docker]} )) || compinit
# End of Docker CLI completions
