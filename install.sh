#!/bin/sh

set -euo pipefail

BREW_DIR=/opt/homebrew/bin
HEREROCKS_DIR=${HOME}/.local/share/nvim/lazy-rocks/hererocks/bin

# Command Line Tool
xcode-select --install

# Change default terminal because old school
chsh -s /bin/bash

# Brew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
cp ./.bash_profile ${HOME}/.bash_profile

# Install feats and magic
brew update
brew upgrade
brew bundle

# MacOS Container
APPLE_CONTAINER_VERSION=1.7.1
wget -O container.pkg https://github.com/apple/container/releases/download/${APPLE_CONTAINER_VERSION}/container-${APPLE_CONTAINER_VERSION}-installer-signed.pkg
sudo installer -pkg container.pkg -target /
/usr/local/bin/update-container.sh
rm -rf container.pkg

# Create dirs
mkdir -p ${HOME}/.local/bin ${HOME}/.config

# Override .config & .bash_profile
cp -R ./.bash_profile ./.config ${HOME}/

# NeoVim configs
mkdir -p ${HEREROCKS_DIR} 
ln -s ${BREW_DIR}/lua ${HEREROCKS_DIR}/lua
ln -s ${BREW_DIR}/luarocks ${HEREROCKS_DIR}/luarocks

# Tmux
cp .tmux.conf ${HOME}/
mkdir -p ${HOME}/.tmux/plugins ${HOME}/.config/tmux/plugins/tmux-plugins/ ${HOME}/.config/tmux/plugins/catpuccin
git clone git@github.com:tmux-plugins/tmux-cpu.git ${HOME}/.config/tmux/plugins/tmux-plugins/tmux-cpu
git clone git@github.com:tmux-plugins/tmux-battery.git ${HOME}/.config/tmux/plugins/tmux-plugins/tmux-battery
git clone -b v2.1.3 git@github.com:catppuccin/tmux.git ${HOME}/.config/tmux/plugins/catppuccin/tmux

# Pull Ollama Models
OLLAMA_MODELS=("qwen3.8:27b", "qwen4:latest")
brew services start ollama
for model in ${OLLAMA_MODELS[@]}; do
  ollama pull ${model};
done

mkdir -p ${HOME}/Documents/repos/github
cp -R ./pi-skills ${HOME}/Documents/repos/github/
