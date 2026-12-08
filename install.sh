#!/bin/bash

set -euo pipefail

# Install Homebrew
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

# Install uv (standalone installer; sourced via ~/.local/bin/env in stowed ~/.zshrc)
[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
if ! command -v uv &>/dev/null; then
    echo "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
else
    echo "✅ uv already installed"
fi

# Install stow
brew install stow

# Install zsh and plugins
brew install zsh
brew install zsh-autosuggestions zsh-syntax-highlighting

# Install zoxide (configured in stowed ~/.zshrc)
brew install zoxide

# Install neovim
brew install neovim

# Navigate to dotfiles directory
echo "Stowing dotfiles..."
cd "$HOME/dotfiles" || exit

# stow refuses to link over a real file, so move existing zsh configs aside first
for f in .zshrc .zprofile; do
    if [[ -e "$HOME/$f" && ! -L "$HOME/$f" ]]; then
        echo "Moving existing ~/$f to ~/$f.pre-stow"
        mv "$HOME/$f" "$HOME/$f.pre-stow"
    fi
done

# Stow dotfiles packages
stow -R -t ~ zsh uv gh nvim textstudio

echo "Dotfiles setup complete!"
