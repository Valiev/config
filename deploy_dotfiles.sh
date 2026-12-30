#!/bin/bash

set -exu -o pipefail

# Install `stow` CLI tool
command -v stow || brew install stow

# Run stow against given packages
for package in \
  zsh \
  alacritty \
  nvim \
  tmux \
  git \
  herdr;
do
  if [[ $package == zsh && -f ~/.zshrc && ! -L ~/.zshrc ]]; then
    echo "Keeping local ~/.zshrc"
    stow --ignore='^\.zshrc$' zsh -t ~ -vv
  else
    stow "$package" -t ~ -vv
  fi
done
