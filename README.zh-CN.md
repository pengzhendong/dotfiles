<div align="center">

  <img src="docs/logo.svg" width="112" height="112" alt="dotfiles 图标">

  <h1>dotfiles</h1>
  <p><strong>我的个人 macOS 环境，使用 chezmoi 管理。</strong></p>
  <p>macOS · chezmoi · Homebrew</p>

  <p>
    <a href="README.md">English</a>
  </p>

  <p>
    <a href="#全新-macos-安装">全新 macOS 安装</a>
    ·
    <a href="#更新已有-mac">更新</a>
    ·
    <a href="#仓库结构">仓库结构</a>
    ·
    <a href="#管理的配置">管理的配置</a>
    ·
    <a href="templates/">README 模板</a>
  </p>

  <p>
    <img alt="macOS Apple Silicon" src="https://img.shields.io/badge/macOS-Apple%20Silicon-000000?logo=apple&logoColor=white">
    <img alt="由 chezmoi 管理" src="https://img.shields.io/badge/managed%20with-chezmoi-1f6feb">
    <img alt="Homebrew Brewfile" src="https://img.shields.io/badge/Homebrew-Brewfile-FBB040?logo=homebrew&logoColor=white">
  </p>
</div>

我的个人 macOS 环境使用 [chezmoi](https://www.chezmoi.io/) 管理：Homebrew
安装 [Brewfile](Brewfile) 中列出的软件，chezmoi 应用 shell、终端、编辑器、应用偏好
和 macOS 默认设置。

## 亮点

- 通过一个 SSH 仓库即可初始化 Homebrew 软件包、shell、终端、编辑器、应用偏好和 macOS
  默认设置。
- [Brewfile](Brewfile) 是软件包的唯一来源，包含 Android 逆向工具和日常应用。
- LaunchAgents 让 Hammerspoon、Tinycast、Itsycal、Thaw 和腾讯柠檬在登录时自动启动；
  Rime 输入源注册和 Squirrel 部署也已脚本化。
- 可复用的 README 模板和 AI 提示词位于 [templates/](templates/)。

> [!NOTE]
> 密钥、订阅和 macOS 权限弹窗无法完全自动化。
> 请查看[手动完成设置](#手动完成设置)中的清单。

## 全新 macOS 安装

以下步骤用于一台新 Mac。如果是更新已有机器，请看
[更新已有 Mac](#更新已有-mac)。

### 开始之前

如果是从旧 Mac 迁移，请先备份重要文档、应用偏好和其他数据。确保 iCloud 之外的内容
也包含在备份中。

然后更新 macOS，如有需要安装 Xcode Command Line Tools：

```bash
xcode-select --install
```

### 1. 配置 GitHub SSH 访问

仓库使用 SSH。如果没有 SSH key，请先创建，然后把公钥添加到 GitHub：

```bash
ssh-keygen -t ed25519
pbcopy < ~/.ssh/id_ed25519.pub
open https://github.com/settings/ssh/new
```

用 `ssh -T git@github.com` 验证。

### 2. 安装 Homebrew 和 chezmoi

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install chezmoi
```

### 3. 初始化仓库

```bash
chezmoi init git@github.com:pengzhendong/dotfiles.git
```

### 4. 首次 apply 前安装软件包

```bash
brew bundle install --file "$(chezmoi source-path)/Brewfile"
```

首次 apply 之前先安装 Brewfile 中的软件包，这样 Hammerspoon 和 Itsycal 的
LaunchAgent 才能注册，Squirrel 才能安装，Rime 才能部署。Karabiner-Elements、
Squirrel 和 ZeroTier 会安装系统组件，可能要求输入管理员密码。OrbStack 首次启动
可能需要完成初始化。Thaw 需要 macOS 27；如果系统较旧，请在升级 macOS 后再安装。

### 5. 应用配置

```bash
chezmoi status
chezmoi diff
chezmoi apply
```

然后注销并重新登录，让 macOS 注册 Squirrel、其输入源和其他登录项。

### 手动完成设置

有些设置属于密钥、机器特定标识或系统权限弹窗，因此有意不放进 chezmoi：

- **Clash Verge** — 导入订阅。这里的 `~/.ssh/config` 通过 `127.0.0.1:7897`
  代理 GitHub SSH，与 Clash Verge 的默认混合端口一致。开启系统代理或 TUN。
  订阅和节点选择保留在每台 Mac 本地。
- **Rime / Squirrel** — 首次 apply 后注销并重新登录，让输入法完成注册。
  `run_onchange_rime_input.sh` 会把 Squirrel 添加为输入源并选中它；如果没有出现，
  请在系统设置 → 键盘 → 输入源中手动添加。
- **密钥和登录** — `~/.dsh/.credentials.yaml` 被 chezmoi 忽略。登录 DeepSeek
  Harness 并填写阿里云 Token Plan API Key；运行 `gh auth login`；登录 ChatGPT。
- **Itsycal 日历** — `SelectedCalendars` 保存的是本地 EventKit 标识符，不进行管理；
  换新 Mac 时需要重新选择日历。
- **权限和系统组件** — 在弹窗中为 Hammerspoon、Tinycast、Karabiner-Elements 和
  Squirrel 授予辅助功能/自动化权限；批准 Karabiner、Squirrel 和 ZeroTier 的系统
  组件；打开一次 OrbStack 完成初始化。
- **无头 Mac mini** — FileVault 和自动登录需要手动设置。如果需要无人值守恢复，
  请关闭 FileVault 并启用自动登录；电源脚本只会检查这些状态并打印警告。
- **macOS 更新** — Command Line Tools/Xcode 更新需要单独安装。

## 更新已有 Mac

```bash
chezmoi update --apply=false
chezmoi status
chezmoi diff
chezmoi apply
```

应用前请先在本地检查 diff，尤其是你在这台 Mac 上修改过应用设置时。直接运行
`chezmoi update` 会一步拉取并应用。要安装 Brewfile 中新增的软件包，请运行：

```bash
brew bundle install --file "$(chezmoi source-path)/Brewfile"
```

修改 [Brewfile](Brewfile) 即可调整共享软件包列表。`brew bundle dump --file=-`
会打印当前 Mac 上的软件包，便于对比。

## 仓库结构

| 路径 | 用途 |
| --- | --- |
| [Brewfile](Brewfile) | Homebrew formula 和 cask |
| `dot_zshrc`、`dot_zshenv`、`dot_gitconfig`、`dot_gitignore` | Shell 和 Git 配置 |
| `dot_dsh/` | DeepSeek Harness 静态 profile 配置 |
| `.chezmoiscripts/` | apply 时执行的 macOS 默认设置、登录代理和应用配置 |
| `.chezmoitemplates/` | iTerm2 profile 和 Warp 设置模板 |
| [templates/](templates/) | 新项目可复用的 README 模板和 AI 提示词 |
| `.chezmoiexternal.toml`、`.chezmoiignore` | 外部仓库和忽略规则 |
| [private_Library/Rime/](private_Library/Rime/) | Rime 覆盖配置 |
| `private_dot_ssh/private_config` | SSH 客户端配置 |

## 管理的配置

- **macOS** — 脚本设置 Dock 位置和最近使用的应用、触控板三指拖拽、内置键盘的
  Caps Lock/Control 互换、菜单栏偏好和 Mac mini 电源设置。还会配置 Itsycal、Thaw
  和腾讯柠檬的偏好，并注册 LaunchAgents，让 Hammerspoon、Tinycast、Itsycal、Thaw
  和腾讯柠檬在登录时自动启动。
- **iTerm2** — 安装 `Dotfiles` profile（包含字体、浅色/深色配色和竖线光标），
  将其设为新会话默认 profile，并关闭点击时选中命令和遮罩剩余内容。iTerm2 启动时
  读取这些偏好。编辑 [profile](.chezmoitemplates/iterm2-profile.json) 即可更新。
- **Warp** — 管理 [按键绑定](dot_warp/keybindings.yaml)，并把
  [共享设置](.chezmoitemplates/warp-settings.toml) 合并进 `~/.warp/settings.toml`。
  账号设置、agent 配置和 MCP 服务器需要单独管理。
- **Tinycast** — 将启动器快捷键设为 `⌥ Space`，界面设为简体中文，快捷操作语言设为
  中文，并注册 LaunchAgent 让 Tinycast 登录时启动。修改偏好后请重新启动 Tinycast。
- **Rime** — 把 Squirrel 注册为输入源并选中它。Rime 覆盖配置位于
  `private_Library/Rime/`；部署脚本会在 apply 后重新编译。首次 apply 后请注销并
  重新登录。
- **DeepSeek Harness** — 管理 `dot_dsh/` 下的静态桌面 profile 配置；凭据和会话数据
  留在本地，并被 chezmoi 忽略。
- **ChatGPT / Codex** — 管理 `~/.codex/keybindings.json`（移除 `openAvatarOverlay`
  宠物浮窗的 Option+Space 快捷键），并在 `~/.codex/config.toml` 中设置
  `features.respect_system_proxy = true`，让 Responses WebSocket 传输使用 macOS
  系统代理，避免重试直连。只修改这一个键；受信任项目、MCP 服务器和插件保留在每台
  Mac 本地。脚本运行后请完全退出并重新打开 ChatGPT。
- **Android** — `dot_zshenv` 导出 `ANDROID_HOME`，把 SDK 的 emulator 和
  platform-tools 加入 `PATH`，并用 Homebrew SDK 根目录包装 `sdkmanager`。Brewfile
  安装 Android 命令行工具、platform-tools、Temurin、apktool、jadx 和 scrcpy。SDK
  组件和 AVD 保留在每台 Mac 本地；`frida-tools` 通过
  `uv tool install frida-tools` 单独安装。
- **NeatDownloadManager** — 通过 `run_after_install-neatdownloadmanager.sh` 从官方
  已公证的 DMG 安装，并校验固定的 SHA-256（Homebrew 主仓库没有官方 cask）。
  浏览器扩展和下载设置保留在每台 Mac 本地。

[.chezmoiexternal.toml](.chezmoiexternal.toml) 会拉取 Oh My Zsh、Powerlevel10k、
Zinit、Oh My Tmux、LazyVim starter、iTerm2 配色集合和 rime-ice。Rime 覆盖配置位于
`private_Library/Rime/`。apply 后，当 Squirrel deployer 可用时会运行部署脚本。
