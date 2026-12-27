#!/bin/sh
# Codex's Responses WebSocket transport does not read the macOS system proxy
# unless features.respect_system_proxy is enabled. Without it every model turn
# retries the WebSocket (15s each, "Reconnecting... 5/5") before falling back
# to HTTPS/SSE, which already uses the system proxy.
#
# Keep this as a focused patch: ~/.codex/config.toml also contains machine-local
# state (trusted projects, MCP servers, plugins), so we do not manage the whole
# file with chezmoi.
set -eu

umask 077
config_dir="${CODEX_HOME:-$HOME/.codex}"
config="$config_dir/config.toml"
mkdir -p "$config_dir"

if [ ! -f "$config" ]; then
  printf '[features]\nrespect_system_proxy = true\n' > "$config"
  exit 0
fi

tmp=$(mktemp "${TMPDIR:-/tmp}/codex-config.XXXXXX")
trap 'rm -f "$tmp"' EXIT HUP INT TERM

awk '
BEGIN {
  in_features = 0
  seen_features = 0
  wrote = 0
}
/^[[:space:]]*\[/ {
  in_features = ($0 ~ /^[[:space:]]*\[[[:space:]]*features[[:space:]]*\][[:space:]]*(#.*)?$/)
  print
  if (in_features) {
    seen_features = 1
    if (!wrote) {
      print "respect_system_proxy = true"
      wrote = 1
    }
  }
  next
}
in_features && /^[[:space:]]*respect_system_proxy[[:space:]]*=/ {
  # Replaced by the canonical line emitted right after the [features] header.
  next
}
{ print }
END {
  if (!seen_features) {
    print ""
    print "[features]"
    print "respect_system_proxy = true"
  }
}
' "$config" > "$tmp"

if ! cmp -s "$tmp" "$config"; then
  cat "$tmp" > "$config"
fi
