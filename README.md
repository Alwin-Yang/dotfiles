# dotfiles

English | [简体中文](README.zh-CN.md)

macOS (Apple Silicon) branch. Configs are linked into `~` with [GNU stow](https://www.gnu.org/software/stow/).

## What is here

| Package | Linked to | Holds |
|---|---|---|
| `zsh/` | `~/.zshrc`, `~/.zprofile` | shell: `PATH`, completion, history, aliases, prompt, plugins |
| `gh/` | `~/.config/gh` | GitHub CLI settings (no token) |
| `rex/` | `~/.config/rex` | Rex terminal: `init.lua` and the Dracula theme file |
| `nvim/` | not linked by the script | Neovim: a [cheat sheet](nvim/README.md); no config yet |

`install.sh` installs the tools and links the packages.

## Install

1. Install git if it is missing:

   ```bash
   xcode-select --install
   ```

2. Clone this branch to `~/dotfiles`:

   ```bash
   git clone -b mac https://github.com/Alwin-Yang/dotfiles.git ~/dotfiles
   ```

3. Run the script with bash:

   ```bash
   /bin/bash ~/dotfiles/install.sh
   ```

The script is safe to run again. It does four things, in this order:

1. Installs Homebrew.
2. Installs with Homebrew: stow, zsh, zsh-autosuggestions, zsh-syntax-highlighting, powerlevel10k, zoxide, eza, fzf, the Meslo Nerd Font, neovim, gh. A package that is already installed but outdated gets upgraded.
3. Installs uv with its own installer.
4. Links `zsh`, `gh` and `rex` into `~`. An existing `~/.zshrc` or `~/.zprofile` that is a real file is moved to `<name>.pre-stow` first.

Not installed by the script:

- Rex itself.
- The runtimes that `zsh/.zprofile` puts on `PATH`: Node (nvm), Miniconda, the python.org Pythons, Console Ninja. Their `PATH` entries do nothing until the tools exist.

## After install: manual steps

These settings live inside apps, not in files, so they are done by hand once per machine.

### 1. Terminal font

Set the font to `MesloLGS Nerd Font` in every terminal you use, so the prompt and the `ls` icons render.

- Terminal.app: Settings › Profiles › Text › Font.
- Cursor / VS Code: `"terminal.integrated.fontFamily": "MesloLGS Nerd Font"` in `settings.json`.
- Rex: see step 3.

### 2. Prompt

Open a new terminal. The Powerlevel10k wizard starts by itself and writes `~/.p10k.zsh`. Run `p10k configure` to redo it later.

### 3. Rex

`init.lua` only covers key bindings. In Rex 1.0.0, `rex.set` does not know the font or theme settings, so these are set in the app:

1. Install Rex: <https://www.superlogical.com/rex/docs/installation>
2. Theme: open the command palette (`shift+cmd+p`), run `Import Theme File`, and pick `~/.config/rex/themes/Dracula`. In the file dialog, `cmd+shift+g` lets you paste the path, since `~/.config` is hidden.
3. Font: Settings › Terminal › Typography › Terminal font, choose `MesloLGS Nerd Font`. Not the `Mono` or `Propo` variants, and not the older `MesloLGS NF`.
4. Optional: Settings › General › Client Info › Remote Control. It is off by default. Turn it on to let `rex do` and coding agents change app settings from the command line.

## Zsh

Both files in `zsh/` are symlinks in `~`, so editing `~/.zshrc` edits the file in this repo.

| File | Read by | Holds |
|---|---|---|
| `zsh/.zprofile` | login shells, before `.zshrc` | `PATH` and environment |
| `zsh/.zshrc` | interactive shells | completion, tools, options, key bindings, aliases, prompt, plugins |
| `~/.p10k.zsh` | sourced by `.zshrc` if present | Powerlevel10k prompt style, generated per machine, not in git |
| `~/.zshrc.local` | sourced by `.zshrc` if present | secrets and machine-only settings, not in git |

What `.zshrc` sets up:

| Keys or command | Does |
|---|---|
| `Tab` | completes subcommands and flags (git, brew, gh, uv, ...), case-insensitive, with a menu |
| `Up` / `Down` | steps through history entries that start with what is already typed |
| `Ctrl-R` | fuzzy-searches history (fzf) |
| `Ctrl-T` | fuzzy-picks a file and inserts its path (fzf) |
| `cd` | zoxide's `z`: a path works as usual, anything else jumps to a directory visited before |
| `zi` | picks a visited directory with fzf |
| `ls`, `ll`, `la`, `lt` | eza: plain, long with git status, long with hidden files, tree |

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

`rex/.config/rex` is linked to `~/.config/rex` as a whole folder.

| File | Holds |
|---|---|
| `rex/.config/rex/init.lua` | key bindings; none yet, Rex's defaults are used |
| `rex/.config/rex/themes/Dracula` | Dracula colors in Ghostty format, the source for the theme import above |

After an edit:

```bash
rex config check && rex config reload
```

## Neovim

`install.sh` installs neovim but does not link anything for it, because there is no config yet.

- [nvim/README.md](nvim/README.md): the everyday commands.
- `nvim/.config/nvim/`: where `init.lua` will go. Once it has files, link it with `cd ~/dotfiles && stow -t ~ nvim` and add `nvim` to the stow line in `install.sh`.

## Branches

| Branch | For |
|---|---|
| `mac` | this Mac |
| `ubuntu`, `ubuntu-public` | Ubuntu machines |
| `main` | the older shared version |

Keep this machine on `mac`. `~/.zprofile` and `~/.config/rex` link into this working tree, and the other branches do not have those files.
