#!/bin/bash

set -euo pipefail

# --- 1. Homebrew --------------------------------------------------------------

if ! command -v brew &>/dev/null; then
    echo "Installing Homebrew..."
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "✅ Homebrew already installed"
fi

# Put brew on PATH for this script (future zsh sessions get it from the stowed ~/.zprofile)
BREW_BIN=/opt/homebrew/bin/brew
eval "$("$BREW_BIN" shellenv)"

brew analytics off

# --- 2. Homebrew packages -----------------------------------------------------

# stow: links the configs in this repo into ~ (step 4)
brew install stow

# zsh and plugins (sourced in stowed ~/.zshrc)
brew install zsh
brew install zsh-autosuggestions zsh-syntax-highlighting

# powerlevel10k prompt (sourced in stowed ~/.zshrc; its wizard writes ~/.p10k.zsh on first start)
brew install powerlevel10k

# zoxide (configured in stowed ~/.zshrc, aliased to cd)
brew install zoxide

# eza (aliased to ls in stowed ~/.zshrc)
brew install eza

# fzf (key bindings loaded in stowed ~/.zshrc, also used by zoxide's `zi`)
brew install fzf

# Nerd Font for the eza icons; set the terminal font to "MesloLGS Nerd Font"
brew install --cask font-meslo-lg-nerd-font

# neovim (config is stowed in step 4)
brew install neovim

# gh (config is stowed in step 4)
brew install gh

# htop (process monitor) and lazygit (git in a full-screen interface)
brew install htop lazygit

# --- 3. uv --------------------------------------------------------------------

# Standalone installer; sourced via ~/.local/bin/env in stowed ~/.zshrc
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
if ! command -v uv &>/dev/null; then
    echo "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
else
    echo "✅ uv already installed"
fi

# --- 4. Link configs with stow ------------------------------------------------

echo "Stowing dotfiles..."
cd "$HOME/dotfiles" || exit

# stow refuses to link over a real file, so move existing zsh configs aside first
for f in .zshrc .zprofile; do
    if [[ -e "$HOME/$f" && ! -L "$HOME/$f" ]]; then
        echo "Moving existing ~/$f to ~/$f.pre-stow"
        mv "$HOME/$f" "$HOME/$f.pre-stow"
    fi
done

# .DS_Store files that Finder drops into the packages would conflict in ~/.config
stow -R --ignore='\.DS_Store' -t ~ zsh gh rex nvim

echo "Dotfiles setup complete!"
