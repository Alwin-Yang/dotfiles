# ~/.zshrc: interactive shells.
# Completion, options, aliases, prompt, plugins. Environment and PATH go in .zprofile.
# Managed with stow from ~/dotfiles (branch: mac).

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- Completion --------------------------------------------------------------

# Tab completes commands, subcommands and flags (git, brew, gh, ...), not just files.
# Keep above Tools: zoxide and uv register their completions with it.
autoload -Uz compinit && compinit

zstyle ':completion:*' menu select                      # pick a candidate with the arrow keys
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'  # lowercase input also matches uppercase

# --- Tools -------------------------------------------------------------------

# uv: puts ~/.local/bin on PATH, then registers completion for its subcommands
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
command -v uv &>/dev/null && eval "$(uv generate-shell-completion zsh)"

# zoxide: `z <dir>` jumps to a directory visited before, `zi` picks one with fzf
eval "$(zoxide init zsh)"

# fzf: Ctrl-R fuzzy-searches history, Ctrl-T inserts a file path, `**<Tab>` completes with fzf
command -v fzf &>/dev/null && source <(fzf --zsh)

# --- Options -----------------------------------------------------------------

# History. The file stays at the macOS default, ~/.zsh_history.
HISTSIZE=12000                 # kept in memory; must exceed SAVEHIST for hist_expire_dups_first
SAVEHIST=10000                 # kept in the file
setopt share_history           # all open shells share one history, live
setopt hist_expire_dups_first  # when the history is full, drop duplicates first
setopt hist_ignore_dups        # do not record the same command twice in a row
setopt hist_verify             # show !! and !$ expansions before running them

# --- Key bindings ------------------------------------------------------------

# Up/Down: step through history entries that start with what is already typed
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

# --- Aliases -----------------------------------------------------------------

# cd through zoxide: plain paths work as before, anything else jumps by history
alias cd="z"

# ls through eza, with file-type icons (needs a Nerd Font in the terminal)
alias ls="eza --icons=always"
alias ll="eza -l --icons=always --git"           # long list with git status
alias la="eza -la --icons=always --git"          # long list, hidden files too
alias lt="eza --tree --level=2 --icons=always"   # tree, two levels deep

# --- Functions ---------------------------------------------------------------

# --- Local -------------------------------------------------------------------

# Secrets and settings for this machine only. Not in git.
[ -f "$HOME/.zshrc.local" ] && . "$HOME/.zshrc.local"

# --- Prompt (Powerlevel10k) --------------------------------------------------

source "$(brew --prefix)/share/powerlevel10k/powerlevel10k.zsh-theme"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# ~/.p10k.zsh is not in dotfiles: each machine generates its own with the wizard,
# which starts by itself on the first shell when the file is missing.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# --- Plugins (Homebrew) ------------------------------------------------------

source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Keep last: it only highlights what is defined before it.
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
