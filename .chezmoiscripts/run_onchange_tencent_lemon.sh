#!/bin/sh
# Tencent Lemon: Simplified Chinese interface and login autostart.
set -eu

[ "$(uname -s)" = Darwin ] || exit 0
[ -d "/Applications/Tencent Lemon.app" ] || exit 0

defaults write com.tencent.Lemon user_defaults_language_key -string zh-Hans
defaults write com.tencent.Lemon dock_on_off_state -bool false

# Launch Tencent Lemon at login through a LaunchAgent.
label=local.tencentlemon.autostart
plist="$HOME/Library/LaunchAgents/$label.plist"

mkdir -p "$HOME/Library/LaunchAgents"
cat > "$plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>local.tencentlemon.autostart</string>
  <key>ProgramArguments</key>
  <array>
    <string>/usr/bin/open</string>
    <string>-g</string>
    <string>-j</string>
    <string>-a</string>
    <string>Tencent Lemon</string>
  </array>
  <key>RunAtLoad</key>
  <true/>
</dict>
</plist>
EOF

uid=$(id -u)
launchctl bootout "gui/$uid/$label" 2>/dev/null || true
launchctl bootstrap "gui/$uid" "$plist" 2>/dev/null || true
