#!/bin/sh
# Install NeatDownloadManager from the notarized official DMG. There is no
# official Homebrew cask, so pin the SHA-256 of the installer used here.
set -eu

[ "$(uname -s)" = Darwin ] || exit 0

app="/Applications/NeatDownloadManager.app"
[ -d "$app" ] && exit 0

url="https://www.neatdownloadmanager.com/file/NeatDMInstaller.dmg"
sha256="c0e301ee4b13504a76eb6c54846c9dcf6d8148d32489b4bb91bd2062d471ef81"
work=$(mktemp -d "${TMPDIR:-/tmp}/neatdm.XXXXXX")

cleanup() {
  hdiutil detach "$work/mnt" >/dev/null 2>&1 || true
  rm -rf "$work"
}
trap cleanup EXIT HUP INT TERM

mkdir -p "$work/mnt"
curl -fsSL --retry 3 --silent --show-error \
  -o "$work/NeatDMInstaller.dmg" "$url"
echo "$sha256  $work/NeatDMInstaller.dmg" | shasum -a 256 -c - >/dev/null
hdiutil attach -nobrowse -readonly -mountpoint "$work/mnt" \
  "$work/NeatDMInstaller.dmg" >/dev/null
ditto "$work/mnt/NeatDownloadManager.app" "$app"
