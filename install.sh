#!/usr/bin/env bash
# Add `source ~/dev/tw/tw.zsh` to ~/.zshrc if not already present.
set -euo pipefail

SRC_LINE='source ~/dev/tw/tw.zsh'
RC="${HOME}/.zshrc"

if grep -qF "$SRC_LINE" "$RC" 2>/dev/null; then
  echo "Already installed in $RC"
else
  printf '\n# tw — Terminal Window switcher\n%s\n' "$SRC_LINE" >> "$RC"
  echo "Added to $RC — run: source ~/.zshrc"
fi

command -v fzf >/dev/null 2>&1 || echo "Warning: fzf not found. Install with: brew install fzf"
