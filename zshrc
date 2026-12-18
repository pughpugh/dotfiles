eval "$(/opt/homebrew/bin/brew shellenv)"

# Paths
typeset -U path
path=(
  "$HOME/.local/bin"
  /opt/homebrew/bin
  /opt/homebrew/sbin
  $path
)

# Mise
if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

# Git prompt
if [[ -f /opt/homebrew/etc/bash_completion.d/git-prompt.sh ]]; then
  source /opt/homebrew/etc/bash_completion.d/git-prompt.sh
elif [[ -f /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh ]]; then
  source /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh
fi

# Prompt: [user@host][dir][git-branch] (matching bash PS1)
setopt PROMPT_SUBST
PROMPT='%F{red}[%n@%m]%F{cyan}[%~]%F{green}$(__git_ps1 "[%s]")%f '

# Editor
export EDITOR=nvim
alias vi='nvim'
alias vim='nvim'

# Colors
export CLICOLOR=1

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY

# Completions
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Line editing (keep bash-style shortcuts despite EDITOR=nvim) & Up/Down history search
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search
