# dotfiles

Personal macOS configuration managed by chezmoi. Homebrew installs the software
listed in [Brewfile](Brewfile), and chezmoi applies files and preferences.

## Set up a Mac

Create an SSH key and add it to GitHub before running this (the repository uses
SSH):

```bash
ssh-keygen -t ed25519
pbcopy < ~/.ssh/id_ed25519.pub
open https://github.com/settings/ssh/new
```

With Homebrew available, run:

```bash
brew install chezmoi
chezmoi init git@github.com:pengzhendong/dotfiles.git
brew bundle install --file "$(chezmoi source-path)/Brewfile"
chezmoi apply
```

Install the Brewfile packages before the first apply so that the Hammerspoon
login agent can be registered and Rime can be deployed. Karabiner-Elements,
Squirrel and ZeroTier install system components and may ask for an administrator
password. OrbStack may ask to finish setup on first launch.

### Finish setup by hand

Some settings are secrets, machine-specific identifiers, or system permission
prompts, so they are intentionally not in chezmoi:

- **Clash Verge** — import the subscription and set the mixed port to `7890`.
  The `~/.ssh/config` here proxies GitHub SSH through `127.0.0.1:7890`, while
  Clash Verge defaults to `7897`. Enable the system proxy or TUN. Subscriptions
  and node choices stay local to each Mac.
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
  Hammerspoon, Tinycast, Karabiner-Elements and Squirrel when prompted; approve
  the Karabiner, Squirrel and ZeroTier system components; open OrbStack once to
  finish setup.
- **Headless Mac mini** — FileVault and automatic login are manual. Turn
  FileVault off and enable automatic login if the Mac must recover unattended;
  the power script only checks these and prints warnings.
- **Thaw** requires macOS 27. On an older release `brew bundle install` fails on
  that cask; install it after upgrading.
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
packages added to the Brewfile, run the bundle command above.

Edit [Brewfile](Brewfile) when you want to change the shared package list.
`brew bundle dump --file=-` prints the packages on the current Mac for comparison.

## Managed configuration

- **macOS** — scripts set Dock position and recents, trackpad three-finger drag,
  the built-in keyboard's Caps Lock/Control swap, and menu bar preferences. They
  also set up Hammerspoon and Itsycal at login and configure Thaw.
- **iTerm2** — installs the `Dotfiles` profile with its fonts and light/dark
  colors, selects it for new sessions, and disables selecting and shading a
  command when clicked. It also sets the vertical-bar cursor. iTerm2 reads these
  preferences on launch. Edit the [profile](.chezmoitemplates/iterm2-profile.json)
  to update it.
- **Warp** — manages [keybindings](dot_warp/keybindings.yaml) and merges
  [shared settings](.chezmoitemplates/warp-settings.toml) into
  `~/.warp/settings.toml`. Account settings, agent configuration and MCP
  servers are managed separately.
- **Tinycast** — sets the launcher shortcut to `⌥ Space`, the interface to
  Simplified Chinese, and the quick action language to Chinese. It also
  registers a LaunchAgent so Tinycast starts at login. Relaunch Tinycast after
  changing its preferences.
- **Rime** — registers Squirrel as an input source and selects it on macOS.
  Rime overrides live under `private_Library/Rime/`; the deploy script rebuilds
  them after apply. Log out and back in after the first apply.
- **Claude Code** — manages shared settings and the Claude HUD configuration.
  Set up the Claude HUD plugin and Bun separately if you use the status line.
  Review local settings such as cc-switch's `env` block before applying.
- **Codex** — sets `features.respect_system_proxy = true` in
  `~/.codex/config.toml` so the Responses WebSocket transport uses the macOS
  system proxy instead of retrying a direct connection. Only that key is
  patched; trusted projects, MCP servers and plugins stay local to each Mac.
  Fully quit and reopen ChatGPT/Codex after the script runs.

[.chezmoiexternal.toml](.chezmoiexternal.toml) fetches Oh My Zsh, Powerlevel10k,
Zinit, Oh My Tmux, LazyVim's starter, the iTerm2 color scheme collection, and
rime-ice. Rime overrides live under `private_Library/Rime/`. The deploy script
runs after apply when the Squirrel deployer is available.
