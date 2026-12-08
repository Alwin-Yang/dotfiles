# ~/.zshrc: interactive shells.
# Aliases, functions, options, plugins. Environment and PATH go in .zprofile.
# Managed with stow from ~/dotfiles (branch: mac).

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# --- Tools -------------------------------------------------------------------

# uv: puts ~/.local/bin on PATH
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# zoxide: `z <dir>` jumps to a directory visited before
eval "$(zoxide init zsh)"

# --- Options -----------------------------------------------------------------

# --- Aliases -----------------------------------------------------------------

# cd through zoxide: plain paths work as before, anything else jumps by history
alias cd="z"

# ls through eza, with file-type icons (needs a Nerd Font in the terminal)
alias ls="eza --icons=always"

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
