# Tools cheat sheet

English | [简体中文](TOOLS.zh-CN.md)

The everyday commands for what `install.sh` installs. The aliases and keys are the ones set in `zsh/.zshrc`, so this describes this setup, not the tools' stock behavior.

The list of all the tools is in the [README](../README.md#tools-at-a-glance).

## Homebrew

| To do this | Run |
|---|---|
| Install a command-line tool | `brew install <name>` |
| Install an app or a font | `brew install --cask <name>` |
| Search for a package | `brew search <text>` |
| Read about a package | `brew info <name>` |
| List what is installed | `brew list` |
| See what has a newer version | `brew outdated` |
| Upgrade everything, or one package | `brew upgrade`, `brew upgrade <name>` |
| Remove a package | `brew uninstall <name>` |
| Delete old downloads and versions | `brew cleanup` |

When a tool should also be on the next machine, add its `brew install` line to `install.sh`.

## stow

Each top-level folder in this repo is a package. Inside a package, the paths mirror `~`: `zsh/.zshrc` becomes `~/.zshrc`, and `rex/.config/rex` becomes `~/.config/rex`.

Run these from `~/dotfiles`.

| To do this | Run |
|---|---|
| Link a package | `stow -t ~ <package>` |
| Link again after adding or moving files | `stow -R -t ~ <package>` |
| Remove a package's links | `stow -D -t ~ <package>` |
| Show what would happen, without doing it | `stow -n -v -t ~ <package>` |

stow refuses to link over a real file. Move that file away first.

## Typing in the shell

Two plugins work while you type. Neither has a command.

| You see | It means | Keys |
|---|---|---|
| Grey text after the cursor | a suggestion from your history (zsh-autosuggestions) | `→` or `Ctrl-E` takes all of it. `Esc` then `f` takes one word |
| The command turns green | the command exists (zsh-syntax-highlighting) | |
| The command turns red | no such command; a typo, or not installed | |
| A path is underlined | the file or folder exists | |

Completion and history:

| Keys | Does |
|---|---|
| `Tab` | completes commands, subcommands, flags and paths. Press it again to open the menu, then pick with the arrow keys |
| `↑` / `↓` | steps through history entries that start with what is already typed. Type `git` then `↑` to see only git commands |
| `Ctrl-R` | fuzzy-searches the whole history, see [fzf](#fzf) |
| `!!` / `!$` | the last command / its last argument. They are shown before they run, so press Enter twice |

History is shared live between all open shells.

Editing the line:

| Keys | Does |
|---|---|
| `Ctrl-A` / `Ctrl-E` | start / end of the line |
| `Ctrl-W` | deletes the word before the cursor |
| `Ctrl-U` | deletes the whole line |
| `Ctrl-K` | deletes from the cursor to the end |
| `Ctrl-L` | clears the screen |
| `Ctrl-C` | drops the line, or stops the running command |

## Prompt

Powerlevel10k draws the prompt. What it shows depends on the answers you gave its wizard: usually the folder, the git branch and its state, and on the right the exit status and the time of the last command.

| To do this | Run |
|---|---|
| Redo the wizard | `p10k configure` |
| Change one detail by hand | edit `~/.p10k.zsh`, then `exec zsh` |

`~/.p10k.zsh` belongs to the machine and is not in this repo.

## zoxide (`cd`)

`cd` is aliased to zoxide's `z`. It records every folder you enter. A folder can be jumped to only after you have been there once.

| Type | Does |
|---|---|
| `cd ~/code/app` | a real path works as always |
| `cd app` | jumps to the most-used folder whose name contains `app` |
| `cd work app` | jumps to a folder whose path contains `work`, then `app` |
| `cd -` | goes back to the previous folder |
| `cd` | goes home |
| `zi` | picks from all remembered folders with fzf |
| `zi app` | the same, filtered to `app` first |
| `zoxide query -l` | lists the remembered folders, best match first |
| `zoxide remove <path>` | forgets a folder |

## eza (`ls`)

| Type | Shows |
|---|---|
| `ls` | names with icons |
| `ll` | long list: permissions, size, owner, date, git status |
| `la` | the same, with hidden files |
| `lt` | a tree, two levels deep |
| `lt --level=3` | a deeper tree |
| `ll -s modified` | sorted by time, newest last |
| `ll -s size` | sorted by size, largest last |
| `ls -D` | folders only |
| `ll --total-size` | folders with the size of their contents |

The two letters before the name in `ll` are the git status: the first for staged changes, the second for unstaged ones. `M` is modified, `N` is new, `-` is unchanged, `I` is ignored.

Any path can follow: `ll ~/dotfiles`.

## fzf

| Keys or command | Does |
|---|---|
| `Ctrl-R` | searches history. Enter puts the command on the line, without running it |
| `Ctrl-T` | picks files and inserts their paths at the cursor |
| `Esc` then `c` | picks a subfolder and enters it. `Option-C` does the same when the terminal sends Option as Meta |
| `nvim **` then `Tab` | picks a file as the argument. Works after any command |
| `cd **` then `Tab` | picks a folder |
| `kill **` then `Tab` | picks a process |
| `ssh **` then `Tab` | picks a host from `~/.ssh/config` and `known_hosts` |
| `<command> \| fzf` | picks one line from any output, for example `git branch \| fzf` |

Inside the fzf list:

| Keys | Does |
|---|---|
| typing | filters; the letters need not be adjacent |
| `↑` / `↓`, or `Ctrl-K` / `Ctrl-J` | moves |
| `Enter` | takes the highlighted line |
| `Tab` | marks a line, to take several at once (in `Ctrl-T`) |
| `Esc` | cancels |

Search terms:

| Term | Matches |
|---|---|
| `abc def` | lines with both, in any order |
| `'abc` | the exact text `abc` |
| `^abc` | lines that start with `abc` |
| `abc$` | lines that end with `abc` |
| `!abc` | lines without `abc` |

## Neovim

The smallest set that covers editing config files and a bit of code. For a full walkthrough, type `:Tutor` inside nvim: it is the built-in interactive tutorial and takes about 30 minutes.

### Remember these first

| To do this | Do this |
|---|---|
| Open a file | `nvim filename` |
| Start typing | press `i` |
| Stop typing, back to Normal mode | press `Esc` |
| Save | `:w` then Enter |
| Quit | `:q` then Enter |
| Save and quit | `:wq` then Enter |
| Quit without saving | `:q!` then Enter |
| Undo / redo | `u` / `Ctrl-r` |

If you do not know which mode you are in, or keys do nothing, press `Esc` twice first.

### The four modes

| Mode | How to enter | Used for |
|---|---|---|
| Normal | `Esc` | moving, deleting, copying. A file opens in this mode |
| Insert | `i`, `a`, `o` and others | typing |
| Visual | `v`, `V`, `Ctrl-v` | selecting text |
| Command | `:` | commands such as save, quit, replace |

The bottom-left corner shows `-- INSERT --` or `-- VISUAL --`. When it shows nothing, you are in Normal mode.

### Moving

All of these are pressed in Normal mode.

| Keys | Moves to |
|---|---|
| `h` `j` `k` `l` | left, down, up, right (arrow keys work too) |
| `w` / `b` | start of the next / previous word |
| `0` / `$` | start / end of the line |
| `^` | first non-blank character of the line |
| `gg` / `G` | start / end of the file |
| `42G` or `:42` | line 42 |
| `Ctrl-d` / `Ctrl-u` | half a page down / up |
| `%` | the matching bracket |
| `f` plus a character | the next such character on this line, for example `f=` |

### Entering Insert mode

| Key | Where typing starts |
|---|---|
| `i` / `a` | before / after the cursor |
| `I` / `A` | start / end of the line |
| `o` / `O` | a new line below / above |

### Deleting and changing

| Keys | Does |
|---|---|
| `x` | deletes the character under the cursor |
| `dd` | deletes the whole line |
| `dw` | deletes up to the start of the next word |
| `D` | deletes to the end of the line |
| `cw` | deletes the word and starts typing |
| `cc` | clears the line and starts typing |
| `r` plus a character | replaces the character under the cursor with it |
| `J` | joins the next line onto this one |
| `.` | repeats the last change |

A number in front repeats the command: `3dd` deletes 3 lines, `5j` moves down 5 lines.

### Action + range

Most commands are built from "what to do" plus "which text". Knowing this pattern beats memorizing keys.

| What to do | Which text | Example |
|---|---|---|
| `d` delete | `w` to the next word | `dw` |
| `c` change (delete, then Insert mode) | `$` to the end of the line | `c$` |
| `y` copy | `iw` the word under the cursor | `yiw` |
| | `i"` the text inside the quotes | `ci"` changes the text inside the quotes |
| | `i(` the text inside the brackets | `di(` empties the brackets |
| | `ip` the paragraph under the cursor | `yip` copies the paragraph |

### Copy and paste

| Keys | Does |
|---|---|
| `yy` | copies the whole line |
| `yw` | copies a word |
| `p` / `P` | pastes after / before the cursor |
| `"+y` | copies to the system clipboard (select first, or add a range, as in `"+yy`) |
| `"+p` | pastes from the system clipboard |

Deleted text also goes into the paste buffer, so `dd` followed by `p` is cut and paste.

Select in Visual mode, then act on the selection:

| Key | Selects |
|---|---|
| `v` | by character |
| `V` | by whole line |
| `Ctrl-v` | a rectangular block |

With text selected, press `y` to copy, `d` to delete, `c` to change, `>` / `<` to indent.

### Search and replace

| Type | Does |
|---|---|
| `/text` then Enter | searches downward |
| `?text` then Enter | searches upward |
| `n` / `N` | next / previous match |
| `*` | searches for the word under the cursor |
| `:noh` | clears the search highlight |
| `:s/old/new/g` | replaces every "old" on the current line |
| `:%s/old/new/g` | replaces in the whole file |
| `:%s/old/new/gc` | replaces in the whole file, asking at each match |

### Several files and splits

| Type | Does |
|---|---|
| `:e filename` | opens another file |
| `:ls` | lists the open files |
| `:bn` / `:bp` | next / previous file |
| `:bd` | closes the current file |
| `:sp` / `:vsp` | splits top and bottom / side by side; a filename may follow |
| `Ctrl-w` then `h` `j` `k` `l` | moves between splits |
| `Ctrl-w` then `q` | closes the current split |

### Other

| Type | Does |
|---|---|
| `:set number` | shows line numbers |
| `:set relativenumber` | shows relative line numbers, handy with jumps like `5j` |
| `:help keyword` | opens help, for example `:help dd` |
| `:Tutor` | the built-in interactive tutorial |

### Configuration

The config file is `~/.config/nvim/init.lua`, which is `nvim/.config/nvim/init.lua` in this repo. For now it only turns on line numbers:

```lua
vim.opt.number = true  -- show line numbers
```

These lines are worth adding next:

```lua
vim.opt.relativenumber = true   -- relative line numbers
vim.opt.expandtab = true        -- Tab inserts spaces
vim.opt.shiftwidth = 2          -- indent width
vim.opt.tabstop = 2
vim.opt.ignorecase = true       -- search ignores case
vim.opt.smartcase = true        -- unless the search has a capital letter
vim.opt.clipboard = "unnamedplus"  -- y and p use the system clipboard
```

## gh

Sign in once per machine with `gh auth login`. `gh auth status` shows the account.

| To do this | Run |
|---|---|
| Clone a repository | `gh repo clone <owner>/<name>` |
| Put the current folder on GitHub | `gh repo create` |
| Open the repository in the browser | `gh browse` |
| Open a pull request for the current branch | `gh pr create` |
| List the open pull requests | `gh pr list` |
| See your pull requests and their checks | `gh pr status` |
| Check out someone's pull request | `gh co <number>`, short for `gh pr checkout` |
| Open a pull request in the browser | `gh pr view --web` |
| Merge a pull request | `gh pr merge` |
| List or open an issue | `gh issue list`, `gh issue create` |
| Watch a CI run | `gh run list`, `gh run watch` |

The `co` alias is in `gh/.config/gh/config.yml`.

## uv

In a project:

| To do this | Run |
|---|---|
| Start a project | `uv init <name>` |
| Add or remove a dependency | `uv add <package>`, `uv remove <package>` |
| Run a script or a command in the project's environment | `uv run script.py`, `uv run pytest` |
| Install what `pyproject.toml` and `uv.lock` list | `uv sync` |
| See the dependency tree | `uv tree` |

`uv run` creates `.venv` and installs what is missing, so there is no environment to activate.

Python versions:

| To do this | Run |
|---|---|
| Install a Python version | `uv python install 3.12` |
| List the versions | `uv python list` |
| Fix the project's version | `uv python pin 3.12` |

Command-line tools written in Python:

| To do this | Run |
|---|---|
| Run a tool once without installing it | `uvx ruff check` |
| Install a tool for good | `uv tool install ruff` |
| List or upgrade the installed tools | `uv tool list`, `uv tool upgrade --all` |

Elsewhere:

| To do this | Run |
|---|---|
| Make an environment by hand | `uv venv`, then `source .venv/bin/activate` |
| Use it like pip | `uv pip install -r requirements.txt` |
| Update uv itself | `uv self update` |

## htop

Start it with `htop`. The bars at the top are one per CPU core, then memory and swap. Below them is the process list.

On a Mac keyboard the `F` keys need `fn`. The letter keys below do the same and are easier.

| Key | Does |
|---|---|
| `q` | quits |
| `↑` / `↓` | selects a process |
| `/` | searches by name; `Enter` keeps the match selected |
| `\` | filters: shows only the processes that match |
| `P` / `M` / `T` | sorts by CPU / memory / running time |
| `<` or `>` | picks any column to sort by |
| `I` | reverses the sort |
| `t` | tree view: who started what |
| `u` | shows one user's processes |
| `F` | follows the selected process as the list reorders |
| `Space` | tags a process, to act on several |
| `k` | kills the selected or tagged processes |
| `S` | setup: meters, columns, colors |
| `h` or `?` | help |

After `k`, pick the signal and press `Enter`. `15 SIGTERM` asks the process to exit. `9 SIGKILL` forces it, when asking did not work.

On macOS, plain `htop` cannot read the details of processes that are not yours. `sudo htop` shows them all.

## lazygit

Run `lazygit` inside a git repository. The left side has five panels; the right side shows the selected item.

| Panel | Holds |
|---|---|
| `1` Status | the repository and the current branch |
| `2` Files | changed files |
| `3` Branches | local branches; other tabs hold remotes and tags |
| `4` Commits | history; another tab holds the reflog |
| `5` Stash | stashed changes |

Everywhere:

| Key | Does |
|---|---|
| `1` to `5` | jumps to a panel |
| `←` / `→`, or `h` / `l` | previous / next panel |
| `↑` / `↓`, or `k` / `j` | moves in the list |
| `[` / `]` | previous / next tab of the panel |
| `Enter` | goes into the item |
| `Esc` | goes back, or cancels |
| `?` | lists the keys for the current panel |
| `/` | searches the list |
| `+` | enlarges the panel |
| `p` / `P` | pull / push |
| `z` / `Z` | undo / redo the last git action |
| `:` | runs a shell command |
| `q` | quits |

Files panel:

| Key | Does |
|---|---|
| `Space` | stages or unstages the file |
| `a` | stages or unstages everything |
| `Enter` | opens the file to stage single lines or hunks with `Space` |
| `c` | commits: type the message, then `Enter` |
| `A` | adds the staged changes to the last commit |
| `d` | discards the file's changes |
| `s` | stashes all changes |
| `e` | opens the file in the editor |
| `i` | adds the file to `.gitignore` |
| `f` | fetches |

Branches panel:

| Key | Does |
|---|---|
| `Space` | checks out the branch |
| `n` | creates a branch from the selected one |
| `-` | checks out the previous branch |
| `M` | merges the selected branch into the current one |
| `r` | rebases the current branch onto the selected one |
| `R` | renames |
| `d` | deletes |
| `o` | opens a pull request in the browser |

Commits panel:

| Key | Does |
|---|---|
| `Enter` | shows the files in the commit |
| `r` | rewords the message |
| `s` | squashes the commit into the one below |
| `f` | the same, dropping this commit's message |
| `d` | drops the commit |
| `t` | reverts it with a new commit |
| `C`, then `V` | copies the commit, then pastes it on the current branch (cherry-pick) |
| `Ctrl-J` / `Ctrl-K` | moves the commit down / up |
| `g` | reset options |

Stash panel: `Space` applies, `g` pops, `d` drops.

The usual round: `2` to the files, `Space` on each file to stage, `c` and a message to commit, `P` to push.

## Rex

Rex is installed by hand, see the [README](../README.md#setup). These are its default keys on a Mac; `init.lua` binds none of its own.

| Keys | Does |
|---|---|
| `cmd+t` | new tab |
| `ctrl+tab` / `ctrl+shift+tab` | next / previous tab |
| `cmd+1`, `cmd+2`, ... | goes to that tab |
| `cmd+d` / `shift+cmd+d` | splits the pane right / down |
| `cmd+enter` | splits in whichever direction fits best |
| `alt+cmd+arrows` | focuses the pane in that direction |
| `shift+cmd+enter` | zooms the focused pane |
| `cmd+w` | closes the pane |
| `cmd+k` | changes session |
| `cmd+p` | go to anything: a pane, tab or session |
| `shift+cmd+p` | command palette, where every action can be found by name |

When the Rex server restarts, each pane comes back in its folder. `init.lua` also brings back some programs that were running:

| Program | Comes back as |
|---|---|
| Claude Code | the same conversation, with permission checks on even if it was started with `--dangerously-skip-permissions` |
| `ssh <host>` | a new connection to the same host. Only the flags `-A` and `-p <port>` are allowed |
| `htop`, `lazygit` | started again, when they were started with no flags |

A program under `sudo`, such as `sudo htop`, does not come back.

To see why a pane's program would not come back, run this inside the pane:

```bash
rex block call -b "$REX_BLOCK" program_resume_records
```

Changing `init.lua` is covered in the [README](../README.md#changing-a-config).
