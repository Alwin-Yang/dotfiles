# dotfiles

[English](README.md) | 简体中文

用于 macOS（Apple Silicon）的配置，用 [GNU stow](https://www.gnu.org/software/stow/) 链接到 `~`。这份文档讲怎么配好一台机器、怎么修改配置。工具怎么用，看 [TOOLS.zh-CN.md](docs/TOOLS.zh-CN.md)。

## 仓库里有什么

| 路径 | 链接到 | 内容 |
|---|---|---|
| `zsh/` | `~/.zshrc`、`~/.zprofile` | shell 配置 |
| `gh/` | `~/.config/gh` | GitHub CLI 的设置（不含 token） |
| `rex/` | `~/.config/rex` | Rex 终端：`init.lua` 和 Dracula 主题文件 |
| `nvim/` | `~/.config/nvim` | Neovim：`init.lua` |
| `install.sh` | | 安装工具并链接上面的包 |
| `docs/` | | [TOOLS.zh-CN.md](docs/TOOLS.zh-CN.md)：工具怎么用 |

## 使用步骤

在一台新机器上按顺序做。

1. 没有 git 的话先装：

   ```bash
   xcode-select --install
   ```

2. 把这个分支克隆到 `~/dotfiles`：

   ```bash
   git clone -b mac https://github.com/Alwin-Yang/dotfiles.git ~/dotfiles
   ```

3. 运行脚本：

   ```bash
   /bin/bash ~/dotfiles/install.sh
   ```

   它安装 Homebrew、[各个工具](#工具总览)和 uv，然后链接 `zsh`、`gh`、`rex`、`nvim`。已有的 `~/.zshrc` 或 `~/.zprofile` 如果是普通文件，会先改名为 `<文件名>.pre-stow`。脚本可以重复运行。

4. 把终端字体设成 `MesloLGS Nerd Font`，提示符和 `ls` 的图标才能正常显示。

   - 系统终端（Terminal.app）：设置 › 描述文件 › 文本 › 字体。
   - Cursor / VS Code：在 `settings.json` 里写 `"terminal.integrated.fontFamily": "MesloLGS Nerd Font"`。

5. 开一个新终端。Powerlevel10k 的向导会自动启动，回答完它的问题就会生成 `~/.p10k.zsh`。

6. 配置 Rex。脚本不安装它，它的字体和主题也只能在应用里设。

   1. 安装：<https://www.superlogical.com/rex/docs/installation>
   2. 主题：在命令面板（`shift+cmd+p`）里运行 `Import Theme File`，选择 `~/.config/rex/themes/Dracula`。在文件选择框里按 `cmd+shift+g` 可以直接粘贴路径。
   3. 字体：Settings › Terminal › Typography › Terminal font。选 `MesloLGS Nerd Font`，不要选 `Mono`、`Propo` 变体或旧的 `MesloLGS NF`。
   4. 可选：打开 Settings › General › Client Info › Remote Control，`rex do` 和编程助手才能修改应用的设置。

脚本也不安装 `zsh/.zprofile` 加进 `PATH` 的运行环境：Node（nvm）、Miniconda、python.org 的 Python、Console Ninja。需要哪个就手动装哪个。

## 工具总览

脚本装的工具。点名字可以看它怎么用。

| 工具 | 是什么 | 从这里开始 |
|---|---|---|
| [Homebrew](docs/TOOLS.zh-CN.md#homebrew) | 安装和更新其他所有工具 | `brew install <名字>` |
| [stow](docs/TOOLS.zh-CN.md#stow) | 把仓库里的配置链接到 `~` | `stow -R -t ~ zsh` |
| [zsh 插件](docs/TOOLS.zh-CN.md#在-shell-里打字) | 打字时的建议和颜色 | 不用运行什么 |
| [Powerlevel10k](docs/TOOLS.zh-CN.md#提示符) | 提示符 | `p10k configure` |
| [zoxide](docs/TOOLS.zh-CN.md#zoxidecd) | 记得你去过哪的 `cd` | `cd <名字的一部分>` |
| [eza](docs/TOOLS.zh-CN.md#ezals) | 带图标和 git 状态的 `ls` | `ll` |
| [fzf](docs/TOOLS.zh-CN.md#fzf) | 模糊搜索历史、文件和任何列表 | `Ctrl-R` |
| Meslo Nerd Font | 带图标的字体 | 在终端里设置，见上面第 4 步 |
| [Neovim](docs/TOOLS.zh-CN.md#neovim) | 编辑器 | `nvim <文件>` |
| [gh](docs/TOOLS.zh-CN.md#gh) | 在命令行里用 GitHub | `gh pr create` |
| [uv](docs/TOOLS.zh-CN.md#uv) | Python 的项目、版本和工具 | `uv run <脚本>` |
| [htop](docs/TOOLS.zh-CN.md#htop) | 进程监视器 | `htop` |
| [lazygit](docs/TOOLS.zh-CN.md#lazygit) | 全屏界面的 git | `lazygit` |

[Rex](docs/TOOLS.zh-CN.md#rex) 在第 6 步手动安装。

## 修改配置

链接过去的都是软链接，所以编辑 `~/.zshrc` 就是编辑仓库里的文件。

1. 编辑文件。
2. 运行下表最后一列的命令。
3. 在 `~/dotfiles` 里提交改动。

| 文件 | 内容 | 改完之后 |
|---|---|---|
| `zsh/.zprofile` | `PATH` 和环境变量 | `exec zsh -l` |
| `zsh/.zshrc` | 交互相关的一切：补全、alias、按键、提示符、插件 | `zsh -n ~/.zshrc && exec zsh -l` |
| `rex/.config/rex/init.lua` | 按键绑定（目前没有）和恢复规则 | `rex config check && rex config reload` |
| `nvim/.config/nvim/init.lua` | Neovim 的选项：目前只开了行号 | 重开 nvim |

- 每台机器自己的、不进 git 的文件：`~/.p10k.zsh`（提示符样式）和 `~/.zshrc.local`（密钥和只属于这台机器的设置）。存在时 `.zshrc` 会加载它们。
- 在包里新增文件之后要重新链接：`cd ~/dotfiles && stow -R -t ~ <包>`。
- 新装的工具要加进 `install.sh`、上面的总览表和 [TOOLS.zh-CN.md](docs/TOOLS.zh-CN.md)。

## 分支

`mac` 用于 macOS，`ubuntu` 和 `ubuntu-public` 用于 Ubuntu，`main` 是早期的通用版本。

Mac 上要一直留在 `mac` 分支：`~/.zprofile` 和 `~/.config/rex` 链接的是这个工作目录里的文件，其他分支没有这些文件。
