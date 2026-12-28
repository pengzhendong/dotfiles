#!/bin/sh
# Register Squirrel (Rime) as a macOS input source and select it.
# The input method only becomes available after logging out and back in.
set -eu

[ "$(uname -s)" = Darwin ] || exit 0
[ -d "/Library/Input Methods/Squirrel.app" ] || exit 0

domain=com.apple.HIToolbox

if ! defaults read "$domain" AppleEnabledInputSources 2>/dev/null |
  grep -q 'im.rime.inputmethod.Squirrel'; then
  defaults write "$domain" AppleEnabledInputSources -array-add \
    '{ "Bundle ID" = "im.rime.inputmethod.Squirrel"; "Input Mode" = "im.rime.inputmethod.Squirrel.Hans"; InputSourceKind = "Input Mode"; }'
  defaults write "$domain" AppleEnabledInputSources -array-add \
    '{ "Bundle ID" = "im.rime.inputmethod.Squirrel"; InputSourceKind = "Keyboard Input Method"; }'
fi

defaults write "$domain" AppleSelectedInputSources -array \
  '{ "Bundle ID" = "im.rime.inputmethod.Squirrel"; "Input Mode" = "im.rime.inputmethod.Squirrel.Hans"; InputSourceKind = "Input Mode"; }'

killall TextInputMenuAgent 2>/dev/null || true
