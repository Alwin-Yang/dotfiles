# ~/.zshrc: interactive shells.
# Aliases, functions, options, plugins. Environment and PATH go in .zprofile.
# Managed with stow from ~/dotfiles (branch: mac).

# --- Tools -------------------------------------------------------------------

# uv: puts ~/.local/bin on PATH
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# zoxide: `z <dir>` jumps to a directory visited before
eval "$(zoxide init zsh)"

# --- Options -----------------------------------------------------------------

# --- Aliases -----------------------------------------------------------------

# --- Functions ---------------------------------------------------------------

# --- Local -------------------------------------------------------------------

# Secrets and settings for this machine only. Not in git.
[ -f "$HOME/.zshrc.local" ] && . "$HOME/.zshrc.local"

# --- Plugins (Homebrew) ------------------------------------------------------

source "$(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Keep last: it only highlights what is defined before it.
source "$(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
