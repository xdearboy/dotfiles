#!/bin/bash
set -euo pipefail

# если скрипт запущен из уже склонированного репо — работаем в нём,
# иначе клонируем в ~/dotfiles
if [[ -f "$(dirname "${BASH_SOURCE[0]}")/Brewfile" ]]; then
  DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
else
  DOTFILES="$HOME/dotfiles"
fi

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
  for p in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    [[ -x "$p" ]] && eval "$("$p" shellenv)"
  done
fi

echo "installing packages..."
# не роняем весь установщик, если один пакет недоступен — конфиги всё равно нужно слинковать
brew bundle --file=Brewfile || echo "  ! некоторые пакеты не установились, см. вывод выше"

# symlinks
echo "linking configs..."

link() {
  local src="$1" dst="$2"
  [[ -e "$src" ]] || { echo "  skip (нет в репо): $src"; return; }
  mkdir -p "$(dirname "$dst")"
  # -n обязателен: без него повторный запуск создаёт симлинк ВНУТРИ каталога
  ln -sfn "$src" "$dst"
  echo "  linked $dst"
}

link "$DOTFILES/.zshrc"          "$HOME/.zshrc"
link "$DOTFILES/.zprofile"       "$HOME/.zprofile"
link "$DOTFILES/.gitconfig"      "$HOME/.gitconfig"
link "$DOTFILES/.tmux.conf"      "$HOME/.tmux.conf"
link "$DOTFILES/.config/starship.toml"               "$HOME/.config/starship.toml"
link "$DOTFILES/.config/alacritty/alacritty.toml"    "$HOME/.config/alacritty/alacritty.toml"
link "$DOTFILES/.config/nvim"                        "$HOME/.config/nvim"
link "$DOTFILES/.config/yazi/yazi.toml"              "$HOME/.config/yazi/yazi.toml"
link "$DOTFILES/.config/yazi/theme/catppuccin.toml"  "$HOME/.config/yazi/theme/catppuccin.toml"
link "$DOTFILES/.config/fastfetch/config.jsonc"      "$HOME/.config/fastfetch/config.jsonc"
link "$DOTFILES/.config/karabiner/karabiner.json"    "$HOME/.config/karabiner/karabiner.json"
link "$DOTFILES/.config/emacs/init.el"               "$HOME/.config/emacs/init.el"
# на macOS VS Code читает настройки отсюда, а не из ~/.config
link "$DOTFILES/.config/Code/User/settings.json" \
     "$HOME/Library/Application Support/Code/User/settings.json"
link "$DOTFILES/.config/vscode/jetbrains-minimal.css" \
     "$HOME/.config/vscode/jetbrains-minimal.css"
link "$DOTFILES/bin/h"             "$HOME/bin/h"
link "$DOTFILES/bin/ssh-connect"   "$HOME/bin/ssh-connect"
chmod +x "$DOTFILES/bin/h" "$DOTFILES/bin/ssh-connect"

# git identity — своя у каждого, поэтому не в репозитории
if [[ ! -f "$HOME/.gitconfig.local" ]]; then
  echo ""
  echo "настройка git (Enter — пропустить, заполнишь потом в ~/.gitconfig.local)"
  read -r -p "  твоё имя для коммитов: " GIT_NAME
  read -r -p "  твой email для коммитов: " GIT_EMAIL
  {
    echo "[user]"
    [[ -n "${GIT_NAME:-}"  ]] && printf '\tname = %s\n'  "$GIT_NAME"
    [[ -n "${GIT_EMAIL:-}" ]] && printf '\temail = %s\n' "$GIT_EMAIL"
  } > "$HOME/.gitconfig.local"
  echo "  создан ~/.gitconfig.local"
fi

# tmux plugins (tmux-resurrect / tmux-continuum ставит tpm, не brew)
if [[ ! -d "$HOME/.tmux/plugins/tpm" ]]; then
  echo "installing tmux plugin manager..."
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi
if [[ -x "$HOME/.tmux/plugins/tpm/bin/install_plugins" ]]; then
  echo "installing tmux plugins..."
  "$HOME/.tmux/plugins/tpm/bin/install_plugins" >/dev/null || true
fi

# fzf-tab
if [[ ! -d "$HOME/.zsh/plugins/fzf-tab" ]]; then
  echo "installing fzf-tab..."
  mkdir -p "$HOME/.zsh/plugins"
  git clone https://github.com/Aloxaf/fzf-tab "$HOME/.zsh/plugins/fzf-tab"
fi

# vscode extensions
if [[ -f "$DOTFILES/vscode/extensions.txt" ]]; then
  if command -v code &>/dev/null; then
    echo "installing vscode extensions..."
    failed_extensions=()
    while IFS= read -r ext || [[ -n "$ext" ]]; do
      [[ -z "$ext" || "$ext" == \#* ]] && continue
      if ! code --install-extension "$ext"; then
        failed_extensions+=("$ext")
      fi
    done < "$DOTFILES/vscode/extensions.txt"
    if (( ${#failed_extensions[@]} )); then
      echo "  ! failed vscode extensions: ${failed_extensions[*]}"
    fi
  else
    echo "  ! VS Code CLI 'code' not found; extensions were skipped"
  fi
fi

echo ""
echo "done! run: exec zsh"
