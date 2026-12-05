# dotfiles

**English** | [Русский](README.md)

dev environment — Catppuccin Mocha + JetBrains Mono Nerd Font

![preview](preview.png)

*Alacritty + tmux + zsh + starship + neovim*

## install

```bash
git clone https://github.com/xdearboy/dotfiles.git ~/dotfiles
cd ~/dotfiles && chmod +x install.sh && ./install.sh
```

after `./install.sh` run `exec zsh`

## stack

| component | tool |
|-----------|------|
| shell | zsh + starship + vi mode |
| editor | neovim (lazy.nvim) |
| terminal | alacritty + tmux |
| files | yazi + eza + bat + fd |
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

### tools

- **zoxide** — smart `cd`
- **fzf-tab** — fuzzy completion
- **atuin** — shell history (cloud sync)
- **direnv** — auto-load `.env` per directory
- **tldr** — simplified man pages

### functions

- `mkcd` — create directory and enter it
- `extract` — extract any archive
- `backup` — backup file with timestamp
- `ports` — show listening ports

## tmux

prefix: `Ctrl+A`

| key | action |
|-----|--------|
| `prefix + \|` | split horizontal |
| `prefix + -` | split vertical |
| `prefix + h/j/k/l` | pane navigation |
| `prefix + r` | reload config |
| `prefix + Ctrl-S` | save session |
| `prefix + Ctrl-R` | restore session |

status bar — session, project language, git, time

auto-saves every 15 min via tmux-continuum

## neovim

LSP — lua, python, typescript, rust, go

| key | action |
|-----|--------|
| `gd` | go to definition |
| `gr` | references |
| `K` | hover documentation |
| `Ctrl+j` | accept copilot |
| `leader + f` | format |
| `leader + e` | file tree |

plugins — telescope, treesitter, copilot, gitsigns, todo-comments, which-key, neo-tree

## vscode

![VS Code with main.py open](vscode-preview.png)

*VS Code · Min Dark · JetBrains Mono*

Extensions are listed in `vscode/extensions.txt` and installed by `install.sh`.
Shared VS Code settings live in `.config/Code/User/settings.json`; theme CSS lives in `.config/vscode/`.
On macOS, the installer links the settings and CSS. The `code` CLI must be in `PATH` to install extensions.

## scripts

- `h` — interactive cheatsheet (← → navigate, q quit)
- `sc user@host` — ssh with auto key deploy

## structure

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
