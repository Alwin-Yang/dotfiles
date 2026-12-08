# ~/.zprofile: login shells, read once, before .zshrc.
# Environment and PATH only. Aliases, plugins and prompt go in .zshrc.
# Managed with stow from ~/dotfiles (branch: mac).

typeset -U path PATH  # drop duplicate PATH entries

# Runtimes and tools. Earlier entries win.
path=(
  "$HOME/.console-ninja/.bin"
  "$HOME/.nvm/versions/node/v20.14.0/bin"
  "$HOME/miniconda3/bin"
  "$HOME/miniconda3/condabin"
  /Library/Frameworks/Python.framework/Versions/3.13/bin
  /Library/Frameworks/Python.framework/Versions/3.8/bin
  /Library/Frameworks/Python.framework/Versions/3.10/bin
  $path
)

# Homebrew. Keep last: it moves its own bin directories to the front of PATH.
eval "$(/opt/homebrew/bin/brew shellenv)"
