#!/usr/bin/env bash
# Instala zsh + oh-my-posh com o tema deste repositório (Ubuntu/Debian)
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo apt update
sudo apt install -y zsh zsh-autosuggestions zsh-syntax-highlighting git curl unzip

mkdir -p ~/.local/bin ~/.config/oh-my-posh
export PATH="$HOME/.local/bin:$PATH"
command -v oh-my-posh >/dev/null || curl -fsSL https://ohmyposh.dev/install.sh | bash -s -- -d ~/.local/bin
oh-my-posh font install meslo

stamp=$(date +%Y%m%d%H%M%S)
for f in ~/.zshrc ~/.config/oh-my-posh/theme.omp.json; do
  if [ -f "$f" ]; then cp "$f" "$f.bak-$stamp"; fi
done
cp "$repo/theme.omp.json" ~/.config/oh-my-posh/theme.omp.json
cp "$repo/zshrc" ~/.zshrc

chsh -s "$(command -v zsh)"
echo "Pronto. Use a fonte 'MesloLGM Nerd Font' no terminal e faça logout/login."
