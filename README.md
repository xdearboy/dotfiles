# dotfiles

[English](README_EN.md) | **Русский**

dev environment — Catppuccin Mocha + JetBrains Mono Nerd Font

![preview](preview.png)

*Alacritty + tmux + zsh + starship + neovim*

## install

```bash
git clone https://github.com/xdearboy/dotfiles.git ~/dotfiles
cd ~/dotfiles && chmod +x install.sh && ./install.sh
```

после `./install.sh` выполни `exec zsh`

## стек

| компонент | инструмент |
|-----------|------------|
| shell | zsh + starship + vi mode |
| editor | neovim (lazy.nvim) |
| terminal | alacritty + tmux |
| файлы | yazi + eza + bat + fd |
| git | delta + lazygit |
| devops | docker + k8s + tofu + ansible |

## shell

### aliases

```
v       nvim .          y       yazi
gs      git status      gl      git log
gd      git diff        ga      git add
gc      git commit      gp      git push
dkup    compose up      dkdown  compose down
k       kubectl         kgp     get pods
tf      tofu            tfa     tofu apply
sc      ssh-connect     h       cheatsheet
```

### инструменты

- **zoxide** — умный `cd`
- **fzf-tab** — fuzzy completion
- **atuin** — история команд (синк через облако)
- **direnv** — автоматически подгружает `.env`
- **tldr** — укороченные man-страницы

### функции

- `mkcd` — создать папку и зайти
- `extract` — распаковать любой архив
- `backup` — бэкап файла с таймстемпом
- `ports` — показать слушающие порты

## tmux

prefix: `Ctrl+A`

| комбинация | действие |
|------------|----------|
| `prefix + \|` | горизонтальный split |
| `prefix + -` | вертикальный split |
| `prefix + h/j/k/l` | навигация по панелям |
| `prefix + r` | перезагрузка конфига |
| `prefix + Ctrl-S` | сохранить сессию |
| `prefix + Ctrl-R` | восстановить сессию |

статус-бар — сессия, язык проекта, git, время

автосейв каждые 15 минут через tmux-continuum

## neovim

LSP — lua, python, typescript, rust, go

| клавиша | действие |
|---------|----------|
| `gd` | перейти к определению |
| `gr` |.references |
| `K` | hover документация |
| `Ctrl+j` | принять copilot |
| `leader + f` | форматировать |
| `leader + e` | файловый менеджер |

плагины — telescope, treesitter, copilot, gitsigns, todo-comments, which-key, neo-tree

## vscode

![VS Code с открытым main.py](vscode-preview.png)

*VS Code · Min Dark · JetBrains Mono*

Расширения перечислены в `vscode/extensions.txt` и устанавливаются через `install.sh`.
Общие настройки VS Code хранятся в `.config/Code/User/settings.json`, CSS темы — в `.config/vscode/`.
На macOS установщик подключает настройки и CSS симлинками; для установки расширений нужен CLI `code` в `PATH`.

## скрипты

- `h` — интерактивная шпаргалка (← → навигация, q выход)
- `sc user@host` — ssh с автодеплоем ключа

## структура

```
dotfiles/
├── install.sh
├── Brewfile
├── .zshrc
├── .zprofile
├── .gitconfig
├── .tmux.conf
├── .macos
├── bin/
│   ├── h
│   └── ssh-connect
├── vscode/
│   └── extensions.txt
└── .config/
    ├── starship.toml
    ├── alacritty/alacritty.toml
    ├── nvim/
    ├── vscode/jetbrains-minimal.css
    ├── yazi/yazi.toml
    ├── karabiner/karabiner.json
    └── Code/User/settings.json
```
