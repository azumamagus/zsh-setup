#!/usr/bin/env bash
# Instala zsh + oh-my-posh com o tema deste repositório (Ubuntu/Debian)
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

sudo apt update
sudo apt install -y zsh zsh-autosuggestions zsh-syntax-highlighting git curl unzip

# Um por vez: se um pacote não existir na sua versão, os demais são instalados
for pkg in fzf zoxide ripgrep fd-find bat eza direnv nmap ffuf python3; do
  sudo apt install -y "$pkg" || echo "AVISO: não foi possível instalar $pkg"
done

mkdir -p ~/.local/bin ~/.config/oh-my-posh
export PATH="$HOME/.local/bin:$PATH"
command -v oh-my-posh >/dev/null || curl -fsSL https://ohmyposh.dev/install.sh | bash -s -- -d ~/.local/bin
oh-my-posh font install meslo

command -v mise >/dev/null || curl -fsSL https://mise.run | sh
mise use -g lazygit lazydocker || echo "AVISO: lazygit/lazydocker não instalados"

stamp=$(date +%Y%m%d%H%M%S)
mkdir -p ~/.config/zsh
for f in ~/.zshrc ~/.config/oh-my-posh/theme.omp.json ~/.config/zsh/{dev,pentest}.zsh; do
  if [ -f "$f" ]; then cp "$f" "$f.bak-$stamp"; fi
done
cp "$repo/theme.omp.json" ~/.config/oh-my-posh/theme.omp.json
cp "$repo/zshrc" ~/.zshrc
cp "$repo"/zsh/{dev,pentest}.zsh ~/.config/zsh/

[ "$(getent passwd "$(id -un)" | cut -d: -f7)" = "$(command -v zsh)" ] || chsh -s "$(command -v zsh)"
echo "Pronto. Use a fonte 'MesloLGM Nerd Font' no terminal e faça logout/login."
