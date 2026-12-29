#!/bin/sh
# Thaw menu bar manager. Only portable preferences: item order, display state,
# and conceal snapshots are per-machine and deliberately left alone.
set -eu

[ "$(uname -s)" = Darwin ] || exit 0

# Restart with killall rather than AppleScript so applying never needs
# Automation permission.
was_running=0
if pgrep -x Thaw >/dev/null; then
  was_running=1
  killall Thaw 2>/dev/null || true
  i=0
  while pgrep -x Thaw >/dev/null && [ "$i" -lt 20 ]; do
    sleep 0.1
    i=$((i + 1))
  done
fi

defaults write com.stonerl.Thaw AllowsBetaUpdates -bool true
defaults write com.stonerl.Thaw UpdateChannel -string beta
defaults write com.stonerl.Thaw SUEnableAutomaticChecks -bool true
defaults write com.stonerl.Thaw SUAutomaticallyUpdate -bool true
defaults write com.stonerl.Thaw SimpleMode -bool false
defaults write com.stonerl.Thaw UseDoubleClickToShowAlwaysHiddenSection -bool true
defaults write com.stonerl.Thaw UseOptionClickToShowAlwaysHiddenSection -bool true
defaults write com.stonerl.Thaw EnableNativeAppHiding -bool false
defaults write com.stonerl.Thaw AppleLanguages -array zh-Hans

if [ "$was_running" = 1 ]; then
  open -a Thaw
fi

# Launch Thaw at login through a LaunchAgent.
if [ -d /Applications/Thaw.app ]; then
  label=local.thaw.autostart
  plist="$HOME/Library/LaunchAgents/$label.plist"

  mkdir -p "$HOME/Library/LaunchAgents"
  cat > "$plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>local.thaw.autostart</string>
  <key>ProgramArguments</key>
  <array>
    <string>/usr/bin/open</string>
    <string>-g</string>
    <string>-j</string>
    <string>-a</string>
    <string>Thaw</string>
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
