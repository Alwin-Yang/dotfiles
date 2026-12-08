# Neovim cheat sheet

English | [简体中文](README.zh-CN.md)

The smallest set that covers editing config files and a bit of code. For a full walkthrough, type `:Tutor` inside nvim: it is the built-in interactive tutorial and takes about 30 minutes.

## Remember these first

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

## The four modes

| Mode | How to enter | Used for |
|---|---|---|
| Normal | `Esc` | moving, deleting, copying. A file opens in this mode |
| Insert | `i`, `a`, `o` and others | typing |
| Visual | `v`, `V`, `Ctrl-v` | selecting text |
| Command | `:` | commands such as save, quit, replace |

The bottom-left corner shows `-- INSERT --` or `-- VISUAL --`. When it shows nothing, you are in Normal mode.

## Moving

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

## Entering Insert mode

| Key | Where typing starts |
|---|---|
| `i` / `a` | before / after the cursor |
| `I` / `A` | start / end of the line |
| `o` / `O` | a new line below / above |

## Deleting and changing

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

## Action + range

Most commands are built from "what to do" plus "which text". Knowing this pattern beats memorizing keys.

| What to do | Which text | Example |
|---|---|---|
| `d` delete | `w` to the next word | `dw` |
| `c` change (delete, then Insert mode) | `$` to the end of the line | `c$` |
| `y` copy | `iw` the word under the cursor | `yiw` |
| | `i"` the text inside the quotes | `ci"` changes the text inside the quotes |
| | `i(` the text inside the brackets | `di(` empties the brackets |
| | `ip` the paragraph under the cursor | `yip` copies the paragraph |

## Copy and paste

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

## Search and replace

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

## Several files and splits

| Type | Does |
|---|---|
| `:e filename` | opens another file |
| `:ls` | lists the open files |
| `:bn` / `:bp` | next / previous file |
| `:bd` | closes the current file |
| `:sp` / `:vsp` | splits top and bottom / side by side; a filename may follow |
| `Ctrl-w` then `h` `j` `k` `l` | moves between splits |
| `Ctrl-w` then `q` | closes the current split |

## Other

| Type | Does |
|---|---|
| `:set number` | shows line numbers |
| `:set relativenumber` | shows relative line numbers, handy with jumps like `5j` |
| `:help keyword` | opens help, for example `:help dd` |
| `:Tutor` | the built-in interactive tutorial |

## Configuration

The config file is `~/.config/nvim/init.lua`, which is `nvim/.config/nvim/` in this repo. It is empty for now, so nvim runs with its defaults.

When you want a config, these lines are a start:

```lua
-- ~/.config/nvim/init.lua
vim.opt.number = true           -- line numbers
vim.opt.relativenumber = true   -- relative line numbers
vim.opt.expandtab = true        -- Tab inserts spaces
vim.opt.shiftwidth = 2          -- indent width
vim.opt.tabstop = 2
vim.opt.ignorecase = true       -- search ignores case
vim.opt.smartcase = true        -- unless the search has a capital letter
vim.opt.clipboard = "unnamedplus"  -- y and p use the system clipboard
```
