#!/bin/sh
# Itsycal menu bar clock. Unicode date format: mm is minutes, MM is month.
set -eu

[ "$(uname -s)" = Darwin ] || exit 0

defaults write com.mowglii.ItsycalApp ClockFormat -string "E MMM d HH:mm"
defaults write com.mowglii.ItsycalApp HideIcon -bool true
defaults write com.mowglii.ItsycalApp ShowEventDays -int 3
defaults write com.mowglii.ItsycalApp HighlightedDOWs -int 65

if pgrep -x Itsycal >/dev/null; then
  killall Itsycal
  open -a Itsycal
fi

# Launch Itsycal at login through a LaunchAgent. The app's own Launch at login
# checkbox uses a legacy login item, which cannot be reproduced through defaults.
if [ -d /Applications/Itsycal.app ]; then
  label=local.itsycal.autostart
  plist="$HOME/Library/LaunchAgents/$label.plist"

  mkdir -p "$HOME/Library/LaunchAgents"
  cat > "$plist" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>local.itsycal.autostart</string>
  <key>ProgramArguments</key>
  <array>
    <string>/usr/bin/open</string>
    <string>-g</string>
    <string>-j</string>
    <string>-a</string>
    <string>Itsycal</string>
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
