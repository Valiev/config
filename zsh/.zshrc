# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
# if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  # source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
# fi
# typeset -g POWERLEVEL9K_INSTANT_PROMPT=off

eval "$(oh-my-posh -c ~/.config/oh-my-posh/config.toml init zsh)"
# eval "$(oh-my-posh -c ~/.config/oh-my-posh/config.toml init zsh)"

# Path to your oh-my-zsh configuration.
plugins=(
  auto-notify
  brew
  docker
  extract
  fancy-ctrl-z
  fzf
  git
  git-extras
  kubectl
  macos
  terraform
  themes
  vi-mode
  zsh-autosuggestions
  zsh-syntax-highlighting
)

ZSH=$HOME/.oh-my-zsh
# ZSH_THEME="bunnyruni"
# ZSH_THEME="ys"
ZSH_THEME="tjkirch"
ZSH_DISABLE_COMPFIX=true
export PATH=/opt/homebrew/bin:/usr/local/sbin:/usr/local/bin:$PATH:/usr/bin:/bin:/usr/sbin:/sbin
export PATH="/opt/homebrew/opt/kubernetes-cli@1.22/bin:$PATH"

alias - -='cd -'
alias -g VIM='| xargs nvim'
alias -g JQ='| jq'

AUTO_NOTIFY_IGNORE+=("git")
fpath+=~/.zfunc

zstyle ":completion:*:commands" rehash 1

function apple_interface_style() {
  (defaults read -g AppleInterfaceStyle 2>/dev/null || echo 'light' ) \
    | tr '[:upper:]' '[:lower:]'
}

function sesh-sessions() {
  {
    exec </dev/tty
    exec <&1
    local session
    session=$(sesh list -t -c | fzf --height 40% --reverse --border-label ' sesh ' --border --prompt '⚡  ')
    zle reset-prompt > /dev/null 2>&1 || true
    [[ -z "$session" ]] && return
    sesh connect $session
  }
}

zle     -N             sesh-sessions
bindkey -M emacs '\es' sesh-sessions
bindkey -M vicmd '\es' sesh-sessions
bindkey -M viins '\es' sesh-sessions

DISABLE_CORRECTION="true"
COMPLETION_WAITING_DOTS="true"
DISABLE_UNTRACKED_FILES_DIRTY="true"
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets pattern)

source ~/.bash_aliases
source $ZSH/oh-my-zsh.sh

# Better history search
autoload -U up-line-or-beginning-search
autoload -U down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey "^[[A" up-line-or-beginning-search # Up
bindkey "^[[B" down-line-or-beginning-search # Down]]
bindkey '^J' fzf-history-widget
bindkey '^[j' fzf-history-widget

COMPLETION_WAITING_DOTS="true"
export HISTIGNORE="ls:cd:cd -:pwd:exit:date:* --help";

eval "$(/opt/homebrew/bin/brew shellenv)"
export GOPATH="$HOME/go"
export PATH="$PATH:$GOPATH/bin"
export PATH="$HOME/.local/bin:$PATH"
# export PATH="$HOME/.cargo/bin:$PATH"
#source "$HOME/.cargo/env"
export TGENV_ARCH=arm64
export TFENV_ARCH=arm64

export FZF_COMPLETION_TRIGGER='...'
export FZF_CTRL_T_OPTS="--select-1 --exit-0"
export HOMEBREW_NO_AUTO_UPDATE=1

# source $HOME/.cargo/env
export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"
eval "$(zoxide init --cmd j zsh)"
export PATH="/opt/homebrew/opt/curl/bin:$PATH"

# source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

[ -f ~/.tars/shell/.tars.zsh ] && source ~/.tars/shell/.tars.zsh

[ -f ~/.ya.bash ] && source ~/.ya.bash

# export PATH="/opt/homebrew/opt/pyside@2/bin:$PATH"

# The next line enables shell completion for TARS utility
[ -f ~/.tars/shell/rc_ext.zsh ] && source ~/.tars/shell/rc_ext.zsh
export NODE_EXTRA_CA_CERTS=/etc/ssl/certs/YandexInternalCA.pem

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/mr-valiev/.lmstudio/bin"
# End of LM Studio CLI section

export STEFANIA_PYTHON=/Users/mr-valiev/.venvs/stefania/bin/python
