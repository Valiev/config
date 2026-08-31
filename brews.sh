#!/usr/bin/env bash
set -e

# command line utils
brew install \
  fzf \
  ripgrep \
  wget \
  zoxide \
  powerlevel10k \
  fd \
  bat \
  showkey \
  cmatrix \
  ncdu \
  tree \
  watch \
  tcpdump \
  telnet \
  pipx \
  yq \
  flock \
  jq \
  ;

# tmux & terminal
brew install \
  iterm2 \
  tmux \
  herdr \
  tpm \
  reattach-to-user-namespace \
  font-hack-nerd-font \
  font-jetbrains-mono-nerd-font \
  ;

# coding
brew install \
  pyenv \
  nvim \
  pre-commit \
  gh \
  git-delta \
  arc \
  ;


# apps
brew install \
  ollama \
  porting-kit \
  rocket \
  spotify \
  obsidian \
  ;

# misc
brew install \
  the-unarchiver \
  ;
