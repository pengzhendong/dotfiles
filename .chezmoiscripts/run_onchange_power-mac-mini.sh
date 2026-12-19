#!/bin/sh
# Keep Mac minis reachable remotely: never sleep, wake for network, restart after panic/power loss.
# Other Macs (laptops) keep their default power settings.
#
# One-time manual steps for a new Mac mini (this script only checks, never changes them):
#   System Settings > Privacy & Security > FileVault: turn off (needs admin password and wait to finish decrypting)
#   System Settings > Users & Groups > Automatically log in as: <user> (needs password; only offered with FileVault off)
#   System Settings > General > Sharing: enable Remote Login (ssh) and Screen Sharing
set -eu

[ "$(uname -s)" = Darwin ] || exit 0

model=$(sysctl -n hw.model 2>/dev/null || true)
if [ "${model#Macmini}" = "$model" ] &&
  ! system_profiler SPHardwareDataType 2>/dev/null | grep -q '^ *Model Name: Mac mini$'; then
  exit 0
fi

want='autorestart=1 disksleep=0 displaysleep=0 sleep=0 womp=1 '
current=$(/usr/bin/pmset -g | awk '/^ (sleep|displaysleep|disksleep|autorestart|womp) /{print $1"="$2}' | sort | tr '\n' ' ')
if [ "$current" != "$want" ]; then
  command='/usr/bin/pmset -a sleep 0 displaysleep 0 disksleep 0 autorestart 1 womp 1'
  if ! sudo -n $command >/dev/null 2>&1; then
    osascript -e "do shell script \"$command\" with administrator privileges"
  fi
fi

# No screen saver and no password lock on wake: remote screen sharing must land on the desktop.
defaults -currentHost write com.apple.screensaver idleTime -int 0
defaults -currentHost write com.apple.screensaver askForPassword -int 0
defaults write com.apple.screensaver askForPassword -int 0

# Read-only checks for the manual steps above; warn only, never modify them.
if ! /usr/bin/fdesetup status 2>/dev/null | grep -qx 'FileVault is Off\.'; then
  echo 'warning: FileVault is on; remote access before login will not work. Turn it off manually.' >&2
fi
if ! sysadminctl -autologin status 2>&1 | grep -q 'Automatic login user:'; then
  echo 'warning: automatic login is off; the Mac will sit at the login screen after a reboot.' >&2
fi
