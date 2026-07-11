#!/bin/bash
set -euo pipefail

DOTFILES="$HOME/dotfiles"

echo "  ┌──────────────────────────────────────┐"
echo "  │  dotfiles installer                  │"
echo "  │  xdearboy                            │"
echo "  └──────────────────────────────────────┘"
echo ""

if [[ ! -d "$DOTFILES" ]]; then
  echo "cloning dotfiles..."
  git clone https://github.com/xdearboy/dotfiles.git "$DOTFILES"
fi

cd "$DOTFILES"

# homebrew
if ! command -v brew &>/dev/null; then
  echo "installing homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

echo "installing packages..."
brew bundle --file=Brewfile

# symlinks
echo "linking configs..."

link() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  ln -sf "$src" "$dst"
  echo "  linked $dst"
}

link "$DOTFILES/.zshrc"          "$HOME/.zshrc"
link "$DOTFILES/.zprofile"       "$HOME/.zprofile"
link "$DOTFILES/.gitconfig"      "$HOME/.gitconfig"
link "$DOTFILES/.tmux.conf"      "$HOME/.tmux.conf"
link "$DOTFILES/.config/starship.toml"               "$HOME/.config/starship.toml"
link "$DOTFILES/.config/alacritty/alacritty.toml"    "$HOME/.config/alacritty/alacritty.toml"
link "$DOTFILES/.config/nvim"                         "$HOME/.config/nvim"
link "$DOTFILES/.config/yazi/yazi.toml"              "$HOME/.config/yazi/yazi.toml"
link "$DOTFILES/.config/fastfetch/config.jsonc"      "$HOME/.config/fastfetch/config.jsonc"
link "$DOTFILES/.config/karabiner/karabiner.json"    "$HOME/.config/karabiner/karabiner.json"
link "$DOTFILES/.config/Code/User/settings.json"     "$HOME/.config/Code/User/settings.json"
link "$DOTFILES/bin/h"             "$HOME/bin/h"
link "$DOTFILES/bin/ssh-connect"   "$HOME/bin/ssh-connect"
chmod +x "$DOTFILES/bin/h" "$DOTFILES/bin/ssh-connect"

# tmux plugins
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
  echo "installing tmux plugin manager..."
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# fzf-tab
if [[ ! -d "$HOME/.oh-my-zsh/custom/plugins/fzf-tab" ]]; then
  echo "installing fzf-tab..."
  mkdir -p "$HOME/.oh-my-zsh/custom/plugins"
  git clone https://github.com/Aloxaf/fzf-tab "$HOME/.oh-my-zsh/custom/plugins/fzf-tab"
fi

# vscode extensions
if command -v code &>/dev/null && [[ -f "$DOTFILES/vscode/extensions.txt" ]]; then
  echo "installing vscode extensions..."
  cat "$DOTFILES/vscode/extensions.txt" | xargs -L 1 code --install-extension
fi

echo ""
echo "done! run: exec zsh"
