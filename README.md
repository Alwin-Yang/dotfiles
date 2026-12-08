# dotfiles

macOS (Apple Silicon) branch. For Ubuntu, use the `ubuntu-public` branch.

## Prerequisites

git is required to clone this repo. Install it first if you don't have it:

```bash
xcode-select --install
```

Everything else (Homebrew, uv, stow, zsh, plugins, prompt, fonts) is handled by `install.sh`.

## Clone

```bash
git clone -b mac https://github.com/Alwin-Yang/dotfiles.git ~/dotfiles
```

## Install

Run the install script with bash. Your login shell can be zsh — that does not matter.

```bash
/bin/bash ~/dotfiles/install.sh
```

This installs Homebrew, uv, and Homebrew packages (stow, zsh, plugins, powerlevel10k, zoxide, eza, fzf, the Meslo Nerd Font, neovim, gh), then stows the zsh, gh and rex configs into your home directory. An existing `~/.zshrc` or `~/.zprofile` is moved to `<name>.pre-stow` first.

Afterwards:

1. Set the terminal font to `MesloLGS Nerd Font` so the prompt and `ls` icons render.
2. Open a new terminal. The Powerlevel10k wizard starts by itself and writes `~/.p10k.zsh`. Run `p10k configure` to redo it later.
3. In Rex, run `Import Theme File` from the command palette and pick `~/.config/rex/themes/Dracula`.

## Zsh

Both files in `zsh/` are symlinked into `~` by stow, so editing `~/.zshrc` edits the file in this repo.

| File | Read by | Holds |
|---|---|---|
| `zsh/.zprofile` | login shells, before `.zshrc` | `PATH` and environment |
| `zsh/.zshrc` | interactive shells | tools, options, aliases, functions, prompt, plugins |
| `~/.p10k.zsh` | sourced by `.zshrc` if present | Powerlevel10k prompt style, generated per machine by `p10k configure`, not in git |
| `~/.zshrc.local` | sourced by `.zshrc` if present | secrets and machine-only settings, not in git |

After an edit:

```bash
zsh -n ~/.zshrc   # syntax check
exec zsh -l       # reload
```

After adding a new file under `zsh/`:

```bash
cd ~/dotfiles && stow -R -t ~ zsh
```

## Rex

`rex/.config/rex` is symlinked to `~/.config/rex` as a whole folder. Rex itself is not installed by `install.sh`.

| File | Holds |
|---|---|
| `rex/.config/rex/init.lua` | key bindings; none yet, Rex's defaults are used |
| `rex/.config/rex/themes/Dracula` | Dracula colors in Ghostty format, imported once through the app |

After an edit:

```bash
rex config check && rex config reload
```

## Branch

Keep this machine on the `mac` branch. `~/.zprofile` and `~/.config/rex` link into this working tree, and the other branches do not have those files.
