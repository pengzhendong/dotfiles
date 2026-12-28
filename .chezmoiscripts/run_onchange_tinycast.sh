#!/bin/sh
# Tinycast launcher: palette hotkey, extension commands in the launcher, aliases.
# Tinycast reads these through NSUserDefaults, so restart it after a change.
set -eu

[ "$(uname -s)" = Darwin ] || exit 0

# Tinycast 0.19 renamed the bundle id; the old com.tinycast.app domain is unused.
domain=com.abueammar.tinycast

defaults write "$domain" "hotkey.togglePalette" -string \
  '{"combo":{"_0":{"carbonModifiers":2048,"carbonKeyCode":49}}}'
defaults write "$domain" compactMode -bool false
defaults write "$domain" extensionsEnabled -bool true
defaults write "$domain" extensionsShowInLauncher -bool true
defaults write "$domain" AppleLanguages -array zh-Hans
defaults write "$domain" quickActionsEnabled -bool true
defaults write "$domain" quickActionLanguage -string zh

# Merge so aliases added in the app on another machine survive.
defaults write "$domain" launcherAliases -dict-add "extension:easydict/easydict" yd

# Launch Tinycast at login through a LaunchAgent. The app's own Launch at Login
# toggle uses SMAppService and only registers when changed from its settings UI,
# so a LaunchAgent keeps autostart reproducible from chezmoi.
if [ -d /Applications/Tinycast.app ]; then
  label=local.tinycast.autostart
  plist="$HOME/Library/LaunchAgents/$label.plist"

  mkdir -p "$HOME/Library/LaunchAgents"
  cat > "$plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>local.tinycast.autostart</string>
  <key>ProgramArguments</key>
  <array>
    <string>/usr/bin/open</string>
    <string>-g</string>
    <string>-j</string>
    <string>-a</string>
    <string>Tinycast</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
</dict>
</plist>
EOF

  uid=$(id -u)
  launchctl bootout "gui/$uid/$label" 2>/dev/null || true
  launchctl bootstrap "gui/$uid" "$plist" 2>/dev/null || true
fi
