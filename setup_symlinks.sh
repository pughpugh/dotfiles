#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

case "$(uname -s)" in
  Darwin)
    ln -si "$DOTFILES_DIR/zshrc" ~/.zshrc
    ln -si "$DOTFILES_DIR/zprofile" ~/.zprofile
    ;;
  Linux)
    ln -si "$DOTFILES_DIR/bashrc" ~/.bashrc
    ln -si "$DOTFILES_DIR/bash_profile" ~/.bash_profile
    ;;
  *)
    echo "Unsupported OS: $(uname -s)" >&2
    exit 1
    ;;
esac
