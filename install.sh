#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v stow >/dev/null 2>&1; then
  echo "GNU Stow is not installed. Install it first (e.g., 'brew install stow')." >&2
  exit 1
fi

PACKAGES=(
  nvim
  ghostty
  zsh
  starship
  fastfetch
  yazi
)

if [[ "$(uname -s)" == "Darwin" ]]; then
  mkdir -p "$HOME/Library/Rime" "$HOME/Library/LaunchAgents" "$HOME/.local/bin"
  if [[ ! -e "$DOTFILES_DIR/rime-ice/Library/Rime/.git" ]]; then
    git -C "$DOTFILES_DIR" submodule update --init --depth=1 rime-ice/Library/Rime
  fi
  PACKAGES+=(rime-ice rime)
fi

cd "$DOTFILES_DIR"
stow -v -t "$HOME" --ignore='(?i)^readme\.md$' "${PACKAGES[@]}"

if [[ "$(uname -s)" == "Darwin" ]]; then
  ICLOUD_RIME_DIR="$HOME/Library/Mobile Documents/com~apple~CloudDocs/Rime"
  for rime_file in yubai.dict.yaml yubai_phrases.txt; do
    if [[ -f "$ICLOUD_RIME_DIR/$rime_file" ]]; then
      ln -sf "$ICLOUD_RIME_DIR/$rime_file" "$HOME/Library/Rime/$rime_file"
    fi
  done
fi

echo "Dotfiles linked successfully."
