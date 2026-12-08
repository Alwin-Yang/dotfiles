# dotfiles

English | [简体中文](README.zh-CN.md)

Configs for macOS (Apple Silicon), linked into `~` with [GNU stow](https://www.gnu.org/software/stow/). This file covers setting up a machine and changing the configs. Using the tools is in [TOOLS.md](docs/TOOLS.md).

## What is here

| Path | Linked to | Holds |
|---|---|---|
| `zsh/` | `~/.zshrc`, `~/.zprofile` | shell config |
| `gh/` | `~/.config/gh` | GitHub CLI settings (no token) |
| `rex/` | `~/.config/rex` | Rex terminal: `init.lua` and the Dracula theme file |
| `nvim/` | `~/.config/nvim` | Neovim: `init.lua` |
| `install.sh` | | installs the tools and links the packages above |
| `docs/` | | [TOOLS.md](docs/TOOLS.md): how to use the tools |

## Setup

Do these in order on a new machine.

1. Install git, if it is missing:

   ```bash
   xcode-select --install
   ```

2. Clone this branch to `~/dotfiles`:

   ```bash
   git clone -b mac https://github.com/Alwin-Yang/dotfiles.git ~/dotfiles
   ```

3. Run the script:

   ```bash
   /bin/bash ~/dotfiles/install.sh
   ```

   It installs Homebrew, the [tools](#tools-at-a-glance) and uv, then links `zsh`, `gh`, `rex` and `nvim`. An existing `~/.zshrc` or `~/.zprofile` that is a real file is moved to `<name>.pre-stow` first. The script is safe to run again.

4. Set the terminal font to `MesloLGS Nerd Font`, so the prompt and the `ls` icons render.

   - Terminal.app: Settings › Profiles › Text › Font.
   - Cursor / VS Code: `"terminal.integrated.fontFamily": "MesloLGS Nerd Font"` in `settings.json`.

5. Open a new terminal. The Powerlevel10k wizard starts by itself. Answer its questions and it writes `~/.p10k.zsh`.

6. Set up Rex. The script does not install it, and its font and theme are set in the app.

   1. Install it: <https://www.superlogical.com/rex/docs/installation>
   2. Theme: in the command palette (`shift+cmd+p`) run `Import Theme File` and pick `~/.config/rex/themes/Dracula`. `cmd+shift+g` in the file dialog lets you paste the path.
   3. Font: Settings › Terminal › Typography › Terminal font. Choose `MesloLGS Nerd Font`, not the `Mono` or `Propo` variants or the older `MesloLGS NF`.
   4. Optional: turn on Settings › General › Client Info › Remote Control, to let `rex do` and coding agents change app settings.

The script also leaves out the runtimes that `zsh/.zprofile` puts on `PATH`: Node (nvm), Miniconda, the python.org Pythons, Console Ninja. Install the ones you need by hand.

## Tools at a glance

What the script installs. Each name links to how to use it.

| Tool | What it is | Start with |
|---|---|---|
| [Homebrew](docs/TOOLS.md#homebrew) | installs and updates everything else | `brew install <name>` |
| [stow](docs/TOOLS.md#stow) | links the configs in this repo into `~` | `stow -R -t ~ zsh` |
| [zsh plugins](docs/TOOLS.md#typing-in-the-shell) | suggestions and colors while you type | nothing to run |
| [Powerlevel10k](docs/TOOLS.md#prompt) | the prompt | `p10k configure` |
| [zoxide](docs/TOOLS.md#zoxide-cd) | `cd` that remembers where you have been | `cd <part of a name>` |
| [eza](docs/TOOLS.md#eza-ls) | `ls` with icons and git status | `ll` |
| [fzf](docs/TOOLS.md#fzf) | fuzzy search for history, files, anything | `Ctrl-R` |
| Meslo Nerd Font | the font with the icons | set it in the terminal, step 4 above |
| [Neovim](docs/TOOLS.md#neovim) | editor | `nvim <file>` |
| [gh](docs/TOOLS.md#gh) | GitHub from the command line | `gh pr create` |
| [uv](docs/TOOLS.md#uv) | Python projects, versions and tools | `uv run <script>` |
| [htop](docs/TOOLS.md#htop) | process monitor | `htop` |
| [lazygit](docs/TOOLS.md#lazygit) | git in a full-screen interface | `lazygit` |

[Rex](docs/TOOLS.md#rex) is installed by hand in step 6.

## Changing a config

The linked files are symlinks, so editing `~/.zshrc` edits the file in this repo.

1. Edit the file.
2. Run the command from the last column.
3. Commit the change in `~/dotfiles`.

| File | Holds | After an edit |
|---|---|---|
| `zsh/.zprofile` | `PATH` and environment | `exec zsh -l` |
| `zsh/.zshrc` | everything interactive: completion, aliases, keys, prompt, plugins | `zsh -n ~/.zshrc && exec zsh -l` |
| `rex/.config/rex/init.lua` | key bindings (none yet) and resume rules | `rex config check && rex config reload` |
| `nvim/.config/nvim/init.lua` | Neovim options: line numbers only, for now | restart nvim |

- Per machine, not in git: `~/.p10k.zsh` (prompt style) and `~/.zshrc.local` (secrets and machine-only settings). `.zshrc` sources both when they exist.
- A new file in a package needs a relink: `cd ~/dotfiles && stow -R -t ~ <package>`.
- A new tool goes into `install.sh`, the table above and [TOOLS.md](docs/TOOLS.md).

## Branches

`mac` is for macOS, `ubuntu` and `ubuntu-public` are for Ubuntu, `main` is the older shared version.

Keep a Mac on `mac`: `~/.zprofile` and `~/.config/rex` link into this working tree, and the other branches do not have those files.
