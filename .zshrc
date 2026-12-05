# -- homebrew --
if [[ -f /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# path/PATH stay deduplicated no matter how many files prepend to them
typeset -U path PATH

# -- prompt — starship --
command -v starship &>/dev/null && eval "$(starship init zsh)"

# -- vi mode --
bindkey -v
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char

# -- history --
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY HIST_FIND_NO_DUPS

command -v atuin &>/dev/null && eval "$(atuin init zsh)"

# -- general --
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS CORRECT INTERACTIVE_COMMENTS NO_BEEP

export EDITOR="nvim" VISUAL="nvim"
export PATH="$HOME/.mimocode/bin:$HOME/.local/bin:$HOME/.cargo/bin:/opt/homebrew/bin:$PATH"

# -- aliases --
alias ..="cd .." ...="cd ../.." ....="cd ../../.."

alias ls="eza --icons --group-directories-first"
alias ll="eza -la --icons --group-directories-first"
alias lt="eza --tree --level=2 --icons"
alias cat="bat --paging=never"
alias find="fd" grep="rg" top="btop" fetch="fastfetch"
alias vim="nvim" v="nvim ."
alias y="yazi" lg="lazygit" m="mosh"

# git
alias g="git" gs="git status" gc="git commit" gp="git push"
alias gl="git log --oneline --graph --decorate"
alias gd="git diff" ga="git add" gb="git branch"
alias gco="git checkout" gsw="git switch" gm="git merge"
alias gr="git restore" gst="git stash"

# docker
alias dk="docker" dkps="docker ps" dkimg="docker images"
alias dkup="docker compose up -d" dkdown="docker compose down"
alias dklog="docker compose logs -f" dksh="docker compose exec"

# k8s
alias k="kubectl" kgp="kubectl get pods" kgs="kubectl get svc"
alias kgn="kubectl get nodes" kaf="kubectl apply -f"
alias klog="kubectl logs -f" kex="kubectl exec -it"
alias kns="kubectl config set-context --current --namespace"

# tofu/ansible
alias tf="tofu" tfi="tofu init" tfp="tofu plan" tfa="tofu apply" tfd="tofu destroy"
alias an="ansible" anp="ansible-playbook"

# network
alias myip="curl -s ifconfig.me" localip="ipconfig getifaddr en0"
alias ping3="ping -c 3" dns="dig +short" serve="python3 -m http.server 8000"
alias sniff="sudo tcpdump -i en0 -l"

BREW_PREFIX="$(brew --prefix 2>/dev/null || echo /opt/homebrew)"

# -- completion --
zmodload zsh/complist
# fpath должен быть заполнен ДО compinit, иначе brew-комплишены не подхватятся
[[ -d "$BREW_PREFIX/share/zsh/site-functions" ]] && fpath+=("$BREW_PREFIX/share/zsh/site-functions")
[[ -d "$HOME/.zsh/completions" ]] && fpath=("$HOME/.zsh/completions" $fpath)
autoload -Uz compinit && compinit

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{green}── %d ──%f'
zstyle ':completion:*:warnings' format '%F{yellow}── no matches ──%f'

bindkey -M menuselect '^[[A' up-line-or-history
bindkey -M menuselect '^[[B' down-line-or-history
bindkey -M menuselect '^[[C' forward-char
bindkey -M menuselect '^[[D' backward-char

export GPG_TTY=$(tty)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# -- functions --
mkcd() { mkdir -p "$1" && cd "$1" }
backup() { cp "$1" "$1.bak.$(date +%Y%m%d%H%M)" }
ports() { lsof -i -P -n | rg LISTEN }

extract() {
  case "$1" in
    *.tar.bz2) tar xjf "$1"   ;;  *.tar.gz)  tar xzf "$1"   ;;
    *.tar.xz)  tar xJf "$1"   ;;  *.bz2)     bunzip2 "$1"   ;;
    *.rar)     unrar x "$1"   ;;  *.gz)      gunzip "$1"    ;;
    *.tar)     tar xf "$1"    ;;  *.tbz2)    tar xjf "$1"   ;;
    *.tgz)     tar xzf "$1"   ;;  *.zip)     unzip "$1"     ;;
    *.Z)       uncompress "$1";;  *.7z)      7z x "$1"      ;;
    *)         echo "'$1' cannot be extracted" ;;
  esac
}

# -- fzf --
if command -v fzf &>/dev/null; then
  export FZF_DEFAULT_OPTS="
    --height 40% --layout=reverse --border --info=inline
    --color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8
    --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc
    --color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8
    --color=selected-bg:#45475a --multi"
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'

  source <(fzf --zsh)
fi

# -- zoxide / direnv --
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"
command -v direnv &>/dev/null && eval "$(direnv hook zsh)"

# -- ssh --
# launchd already provides an agent on macOS; only spawn one if it is missing.
if [ -z "$SSH_AUTH_SOCK" ]; then
  eval "$(ssh-agent -s)" > /dev/null 2>&1
fi
ssh-add -l > /dev/null 2>&1 || ssh-add --apple-use-keychain ~/.ssh/id_ed25519 2>/dev/null

# fuzzy-pick a host out of ~/.ssh/config
s() {
  local host
  host=$(awk '/^[Hh]ost /{for(i=2;i<=NF;i++) if($i !~ /[*?!]/) print $i}' \
    ~/.ssh/config ~/.ssh/config.d/*.conf(N) ~/.orbstack/ssh/config(N) \
    | sort -u | fzf --prompt='ssh> ' --preview 'ssh -G {} | rg "^(hostname|user|port) "')
  [[ -n $host ]] && ssh "$host"
}

# drop a hung ControlMaster socket when a host stops responding
sx() { ssh -O exit "${1:?usage: sx <host>}" }

[[ -d "$HOME/bin" ]] && path=("$HOME/bin" $path)
alias sc="ssh-connect"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/devo/.lmstudio/bin"
# End of LM Studio CLI section

# -- plugins (must stay last) --
# Order matters: fzf-tab needs compinit already done and has to bind Tab before
# autosuggestions/syntax-highlighting wrap the ZLE widgets; syntax-highlighting
# only sees widgets defined before it, so it goes at the very end.
for _ft in ~/.zsh/plugins/fzf-tab ~/.oh-my-zsh/custom/plugins/fzf-tab; do
  [[ -f "$_ft/fzf-tab.plugin.zsh" ]] && source "$_ft/fzf-tab.plugin.zsh" && break
done
unset _ft

ZSH_AUTOSUGGEST_STRATEGY=(completion)
[[ -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && \
  source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
[[ -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && \
  source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
export PATH="$HOME/go/bin:$PATH"
export PATH="/usr/local/bin:$PATH"
