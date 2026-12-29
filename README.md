<div align="center">

  <img src="docs/logo.svg" width="112" height="112" alt="dotfiles icon">

  <h1>dotfiles</h1>
  <p><strong>My personal macOS setup, managed with chezmoi.</strong></p>
  <p>macOS · chezmoi · Homebrew</p>

  <p>
    <a href="README.zh-CN.md">简体中文</a>
  </p>

  <p>
    <a href="#a-fresh-macos-setup">Fresh macOS Setup</a>
    ·
    <a href="#update-an-existing-mac">Update</a>
    ·
    <a href="#repository-layout">Repository layout</a>
    ·
    <a href="#managed-configuration">Managed configuration</a>
    ·
    <a href="templates/">README templates</a>
  </p>

  <p>
    <img alt="macOS Apple Silicon" src="https://img.shields.io/badge/macOS-Apple%20Silicon-000000?logo=apple&logoColor=white">
    <img alt="Managed with chezmoi" src="https://img.shields.io/badge/managed%20with-chezmoi-1f6feb">
    <img alt="Homebrew Brewfile" src="https://img.shields.io/badge/Homebrew-Brewfile-FBB040?logo=homebrew&logoColor=white">
  </p>
</div>

My personal macOS setup is managed with [chezmoi](https://www.chezmoi.io/):
Homebrew installs the software listed in [Brewfile](Brewfile), and chezmoi
applies the shell, terminal, editor, application, and macOS preferences.

## Highlights

- One SSH repository bootstraps Homebrew packages, shell, terminal, editor, app
  preferences, and macOS defaults.
- [Brewfile](Brewfile) is the package source of truth, including Android
  reverse-engineering tools and daily-driver applications.
- LaunchAgents keep Hammerspoon, Tinycast, Itsycal, Thaw, and Tencent Lemon
  starting at login; Rime input registration and Squirrel deployment are
  scripted.
- Reusable README templates and an AI prompt live in [templates/](templates/).

> [!NOTE]
> Secrets, subscriptions, and macOS permission prompts cannot be fully
> automated. See [Finish setup by hand](#finish-setup-by-hand) for the manual
> checklist.

## A Fresh macOS Setup

These instructions are for a new Mac. To update an existing machine, see
[Update an existing Mac](#update-an-existing-mac).

### Before you start

If you are migrating, back up your important documents, app preferences, and
other data first. Make sure anything stored outside iCloud is included in the
backup.

Then update macOS and install Xcode Command Line Tools if needed:

```bash
xcode-select --install
```

### 1. Set up GitHub SSH access

The repository uses SSH. Create an SSH key if you do not have one, then add the
public key to GitHub:

```bash
ssh-keygen -t ed25519
pbcopy < ~/.ssh/id_ed25519.pub
open https://github.com/settings/ssh/new
```

Verify with `ssh -T git@github.com`.

### 2. Install Homebrew and chezmoi

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install chezmoi
```

### 3. Initialize the repository

```bash
chezmoi init git@github.com:pengzhendong/dotfiles.git
```

### 4. Install packages before the first apply

```bash
brew bundle install --file "$(chezmoi source-path)/Brewfile"
```

Install the Brewfile packages before the first apply so the Hammerspoon and
Itsycal launch agents can be registered, Squirrel can be installed, and Rime can
be deployed. Karabiner-Elements, Squirrel, and ZeroTier install system components
and may request an administrator password. OrbStack may ask to finish setup on
first launch. Thaw requires macOS 27; on an older release, install it after
upgrading macOS.

### 5. Apply the configuration

```bash
chezmoi status
chezmoi diff
chezmoi apply
```

Then log out and back in so macOS registers Squirrel, its input source, and the
other login items.

### Finish setup by hand

Some settings are secrets, machine-specific identifiers, or system permission
prompts, so they intentionally stay outside chezmoi:

- **Clash Verge** — import the subscription. The `~/.ssh/config` here proxies
  GitHub SSH through `127.0.0.1:7897`, matching Clash Verge's default mixed
  port. Enable the system proxy or TUN. Subscriptions and node choices stay
  local to each Mac.
- **Rime / Squirrel** — log out and back in after the first apply so the input
  method registers. `run_onchange_rime_input.sh` adds Squirrel as an input
  source and selects it; if it does not appear, add it in System Settings →
  Keyboard → Input Sources.
- **Secrets and logins** — `~/.dsh/.credentials.yaml` is ignored by chezmoi.
  Sign in to DSH and enter the Aliyun Token Plan API key; run `gh auth login`;
  sign in to ChatGPT.
- **Itsycal calendars** — `SelectedCalendars` stores a local EventKit identifier
  and is not managed; choose calendars again on a new Mac.
- **Permissions and system components** — grant Accessibility/Automation to
  Hammerspoon, Tinycast, Karabiner-Elements, and Squirrel when prompted; approve
  the Karabiner, Squirrel, and ZeroTier system components; open OrbStack once to
  finish setup.
- **Headless Mac mini** — FileVault and automatic login are manual. Turn
  FileVault off and enable automatic login if the Mac must recover unattended;
  the power script only checks these and prints warnings.
- **macOS updates** — install Command Line Tools/Xcode updates separately.

## Update an existing Mac

```bash
chezmoi update --apply=false
chezmoi status
chezmoi diff
chezmoi apply
```

Review the diff locally before applying, especially if you edit an app's settings
on this Mac. A plain `chezmoi update` pulls and applies in one step. To install
packages added to the Brewfile, run:

```bash
brew bundle install --file "$(chezmoi source-path)/Brewfile"
```

Edit [Brewfile](Brewfile) to change the shared package list.
`brew bundle dump --file=-` prints the packages on the current Mac for comparison.

## Repository layout

| Path | Purpose |
| --- | --- |
| [Brewfile](Brewfile) | Homebrew formulae and casks |
| `dot_zshrc`, `dot_zshenv`, `dot_gitconfig`, `dot_gitignore` | Shell and Git configuration |
| `dot_dsh/` | DeepSeek Harness static profile configuration |
| `.chezmoiscripts/` | Apply-time macOS defaults, login agents, and app setup |
| `.chezmoitemplates/` | Templates for the iTerm2 profile and Warp settings |
| [templates/](templates/) | Reusable README templates and the AI prompt for new projects |
| `.chezmoiexternal.toml`, `.chezmoiignore` | External repositories and ignore rules |
| [private_Library/Rime/](private_Library/Rime/) | Rime overrides |
| `private_dot_ssh/private_config` | SSH client configuration |

## Managed configuration

- **macOS** — scripts set Dock position and recents, trackpad three-finger drag,
  the built-in keyboard's Caps Lock/Control swap, menu bar preferences, and Mac
  mini power settings. They also configure Itsycal, Thaw, and Tencent Lemon
  preferences and register LaunchAgents so Hammerspoon, Tinycast, Itsycal, Thaw,
  and Tencent Lemon start at login.
- **iTerm2** — installs the `Dotfiles` profile with its fonts, light/dark colors,
  and vertical-bar cursor, selects it for new sessions, and disables selecting
  and shading a command when clicked. iTerm2 reads these preferences on launch.
  Edit the [profile](.chezmoitemplates/iterm2-profile.json) to update it.
- **Warp** — manages [keybindings](dot_warp/keybindings.yaml) and merges
  [shared settings](.chezmoitemplates/warp-settings.toml) into
  `~/.warp/settings.toml`. Account settings, agent configuration, and MCP
  servers are managed separately.
- **Tinycast** — sets the launcher shortcut to `⌥ Space`, the interface to
  Simplified Chinese, and the quick action language to Chinese. It also
  registers a LaunchAgent so Tinycast starts at login. Relaunch Tinycast after
  changing its preferences.
- **Rime** — registers Squirrel as an input source and selects it. Rime overrides
  live under `private_Library/Rime/`; the deploy script rebuilds them after
  apply. Log out and back in after the first apply.
- **DeepSeek Harness** — manages the static desktop profile configuration under
  `dot_dsh/`. Credentials and session data stay local and are ignored by
  chezmoi.
- **ChatGPT / Codex** — manages `~/.codex/keybindings.json` (removes the
  Option+Space shortcut for the `openAvatarOverlay` pet overlay) and sets
  `features.respect_system_proxy = true` in `~/.codex/config.toml` so the
  Responses WebSocket transport uses the macOS system proxy instead of retrying
  a direct connection. Only that key is patched; trusted projects, MCP servers,
  and plugins stay local to each Mac. Fully quit and reopen ChatGPT after the
  script runs.
- **Android** — `dot_zshenv` exports `ANDROID_HOME`, adds the SDK emulator and
  platform-tools to `PATH`, and wraps `sdkmanager` with the Homebrew SDK root.
  The Brewfile installs the Android command-line tools, platform-tools, Temurin,
  apktool, jadx, and scrcpy. SDK components and AVDs stay local to each Mac;
  install `frida-tools` separately with `uv tool install frida-tools`.
- **NeatDownloadManager** — installed from the notarized official DMG by
  `run_after_install-neatdownloadmanager.sh`, with a pinned SHA-256 because
  there is no official Homebrew cask. Its browser extension and download
  settings stay local to each Mac.

[.chezmoiexternal.toml](.chezmoiexternal.toml) fetches Oh My Zsh, Powerlevel10k,
Zinit, Oh My Tmux, LazyVim's starter, the iTerm2 color scheme collection, and
rime-ice. Rime overrides live under `private_Library/Rime/`. The deploy script
runs after apply when the Squirrel deployer is available.
