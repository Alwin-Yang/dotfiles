# dotfiles

[English](README.md) | 简体中文

macOS（Apple Silicon）分支。配置文件用 [GNU stow](https://www.gnu.org/software/stow/) 链接到 `~`。

## 仓库里有什么

| 包 | 链接到 | 内容 |
|---|---|---|
| `zsh/` | `~/.zshrc`、`~/.zprofile` | shell：`PATH`、补全、历史记录、alias、提示符、插件 |
| `gh/` | `~/.config/gh` | GitHub CLI 的设置（不含 token） |
| `rex/` | `~/.config/rex` | Rex 终端：`init.lua` 和 Dracula 主题文件 |
| `nvim/` | 脚本不链接 | Neovim：一份[常用操作速查](nvim/README.zh-CN.md)，还没有配置 |

`install.sh` 负责安装工具并链接这些包。

## 安装

1. 没有 git 的话先装：

   ```bash
   xcode-select --install
   ```

2. 把这个分支克隆到 `~/dotfiles`：

   ```bash
   git clone -b mac https://github.com/Alwin-Yang/dotfiles.git ~/dotfiles
   ```

3. 用 bash 运行脚本：

   ```bash
   /bin/bash ~/dotfiles/install.sh
   ```

脚本可以重复运行。它按顺序做四件事：

1. 安装 Homebrew。
2. 用 Homebrew 安装：stow、zsh、zsh-autosuggestions、zsh-syntax-highlighting、powerlevel10k、zoxide、eza、fzf、Meslo Nerd Font、neovim、gh。已安装但有新版本的包会被升级。
3. 用 uv 自己的安装器安装 uv。
4. 把 `zsh`、`gh`、`rex` 链接到 `~`。已有的 `~/.zshrc` 或 `~/.zprofile` 如果是普通文件，会先改名为 `<文件名>.pre-stow`。

脚本不安装的：

- Rex 本身。
- `zsh/.zprofile` 加进 `PATH` 的运行环境：Node（nvm）、Miniconda、python.org 的 Python、Console Ninja。这些工具没装时，对应的 `PATH` 条目不起作用。

## 安装之后：手动步骤

这些设置存在应用里，不在文件里，每台机器要手动做一次。

### 1. 终端字体

在你用的每个终端里把字体设成 `MesloLGS Nerd Font`，提示符和 `ls` 的图标才能正常显示。

- 系统终端（Terminal.app）：设置 › 描述文件 › 文本 › 字体。
- Cursor / VS Code：在 `settings.json` 里写 `"terminal.integrated.fontFamily": "MesloLGS Nerd Font"`。
- Rex：见第 3 步。

### 2. 提示符

开一个新终端。Powerlevel10k 的向导会自动启动，并生成 `~/.p10k.zsh`。以后想重新配置，运行 `p10k configure`。

### 3. Rex

`init.lua` 只管按键绑定。在 Rex 1.0.0 里，`rex.set` 不认字体和主题这两项设置，所以要在应用里改：

1. 安装 Rex：<https://www.superlogical.com/rex/docs/installation>
2. 主题：打开命令面板（`shift+cmd+p`），运行 `Import Theme File`，选择 `~/.config/rex/themes/Dracula`。`~/.config` 是隐藏目录，在文件选择框里按 `cmd+shift+g` 可以直接粘贴路径。
3. 字体：Settings › Terminal › Typography › Terminal font，选 `MesloLGS Nerd Font`。不要选 `Mono` 或 `Propo` 变体，也不要选旧的 `MesloLGS NF`。
4. 可选：Settings › General › Client Info › Remote Control。默认关闭。打开后，`rex do` 和编程助手才能从命令行修改应用的设置。

## Zsh

`zsh/` 里的两个文件在 `~` 下都是软链接，所以编辑 `~/.zshrc` 就是编辑仓库里的文件。

| 文件 | 谁读它 | 内容 |
|---|---|---|
| `zsh/.zprofile` | login shell，在 `.zshrc` 之前 | `PATH` 和环境变量 |
| `zsh/.zshrc` | 交互式 shell | 补全、工具、选项、按键绑定、alias、提示符、插件 |
| `~/.p10k.zsh` | 存在时由 `.zshrc` 加载 | Powerlevel10k 的提示符样式，每台机器自己生成，不进 git |
| `~/.zshrc.local` | 存在时由 `.zshrc` 加载 | 密钥和只属于这台机器的设置，不进 git |

`.zshrc` 配好的功能：

| 按键或命令 | 作用 |
|---|---|
| `Tab` | 补全子命令和参数（git、brew、gh、uv 等），不区分大小写，带候选菜单 |
| `↑` / `↓` | 在以已输入内容开头的历史命令里翻 |
| `Ctrl-R` | 模糊搜索历史命令（fzf） |
| `Ctrl-T` | 模糊选一个文件并插入它的路径（fzf） |
| `cd` | zoxide 的 `z`：给路径时和平常一样，否则跳到以前去过的目录 |
| `zi` | 用 fzf 在去过的目录里选一个 |
| `ls`、`ll`、`la`、`lt` | eza：普通列表、带 git 状态的详细列表、含隐藏文件的详细列表、树状 |

改完之后：

```bash
zsh -n ~/.zshrc   # 语法检查
exec zsh -l       # 重新加载
```

在 `zsh/` 下新增文件之后：

```bash
cd ~/dotfiles && stow -R -t ~ zsh
```

## Rex

`rex/.config/rex` 整个目录链接到 `~/.config/rex`。

| 文件 | 内容 |
|---|---|
| `rex/.config/rex/init.lua` | 按键绑定；目前没有，用的是 Rex 的默认设置 |
| `rex/.config/rex/themes/Dracula` | Ghostty 格式的 Dracula 配色，上面导入主题时用的源文件 |

改完之后：

```bash
rex config check && rex config reload
```

## Neovim

`install.sh` 会安装 neovim，但不为它链接任何东西，因为还没有配置。

- [nvim/README.zh-CN.md](nvim/README.zh-CN.md)：日常用得到的命令。
- `nvim/.config/nvim/`：以后放 `init.lua` 的地方。里面有文件之后，用 `cd ~/dotfiles && stow -t ~ nvim` 链接，并把 `nvim` 加到 `install.sh` 的 stow 那一行。

## 分支

| 分支 | 用途 |
|---|---|
| `mac` | 这台 Mac |
| `ubuntu`、`ubuntu-public` | Ubuntu 机器 |
| `main` | 早期的通用版本 |

这台机器要一直留在 `mac` 分支。`~/.zprofile` 和 `~/.config/rex` 链接的是这个工作目录里的文件，其他分支没有这些文件。
