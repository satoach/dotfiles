# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
# =========================
# general
# =========================
export EDITOR=vim
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export ZSH_DATA_HOME="${XDG_DATA_HOME}/zsh"

typeset -gU path fpath
path=(
  $HOME/.local/bin(N)
  $HOME/.local/share/bin(N)
  $path
)

# =========================
# key behavior
# =========================
bindkey -e
# 区切り文字から「/」を削除することで、Ctrl-w がスラッシュで止まるようにする
WORDCHARS='*?_-.[]~=&;!#$%^(){}<>'

# =========================
# complition
# =========================
autoload -Uz compinit
compinit -d "${ZSH_DATA_HOME}/.zcompdump"
setopt MENU_COMPLETE
setopt AUTO_LIST
setopt AUTO_MENU

# =========================
# history
# =========================
HISTSIZE=100000
SAVEHIST=100000
HISTFILE=${ZSH_DATA_HOME}/.zsh_history

setopt SHARE_HISTORY
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS

# =========================
# util
# =========================
setopt AUTO_CD
setopt CORRECT
setopt EXTENDED_GLOB
setopt PROMPT_SUBST

# =========================
# alias
# =========================
alias ll='ls -alF'
alias la='ls -A'

# =========================
# command
# =========================
if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init zsh)"
    export HAS_ZOXIDE="y"
fi

# tree の代替
if ! command -v tree >/dev/null 2>&1 && command -v tre >/dev/null 2>&1; then
    tree() { tre "$@"; }
fi

trash-rm-fzf() {
    if ! command -v trash-list >/dev/null 2>&1; then
        echo "Error: 'trash-list' command not found"
        return 1
    fi
    local selected=$(trash-list | fzf --multi | cut -d ' ' -f 3)
    [[ -z "$selected" ]] && { echo "No selected"; return 0; }
    
    for i in ${(f)selected}; do
        echo "rm $i"
        trash-rm "$i"
    done
}

trash-size() {
    local trash_path="$HOME/.local/share/Trash/files"
    echo "trash path: $trash_path"
    ls -laFh "$trash_path"
}

backup() {
    cp -rf "$1" "$1.$(date -I)"
}

printpath() {
    echo $PATH | tr ':' '\n'
}

cd.p() {
    local cdpath=$(bmpath "$@")
    [[ -n "$cdpath" ]] && pushd "$cdpath"
}

cd.r() {
    local cdpath=$(git rev-parse --show-toplevel 2>/dev/null)
    [[ -n "$cdpath" ]] && pushd "$cdpath"
}

cd.w() {
    local cdpath=$(git worktree list | cut -d ' ' -f 1 | fzf)
    [[ -n "$cdpath" ]] && pushd "$cdpath"
}

pandoc-md2pdf() {
    local input=$1
    local output="${input%.md}.pdf"
    local font="${PDF_FONT:-Cica}"
    pandoc --pdf-engine=lualatex \
        --template=eisvogel \
        --listings \
        -V mainfont="$font" \
        -V CJKmainfont="$font" \
        -V colorlinks=true \
        -o "$output" "$input"
}


# =========================
# local env
# =========================
if command -v direnv >/dev/null 2>&1; then
    eval "$(direnv hook zsh)"
fi

# Local settings
[[ -f ~/.local/local.zsh ]] && source ~/.local/local.zsh

# =========================
# plugin (antidote)
# =========================
# ※インストール済み前提:
# git clone https://github.com/mattmc3/antidote ~/.antidote
export ANTIDOTE_HOME=${ZSH_DATA_HOME}/plugins
source ${ZSH_DATA_HOME}/antidote/antidote.zsh
antidote load ${ZSH_DATA_HOME}/plugins/plugins.txt

# # To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# Added by Antigravity CLI installer
export PATH="${HOME}/.local/bin:$PATH"

