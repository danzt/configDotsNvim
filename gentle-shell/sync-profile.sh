#!/usr/bin/env bash
# Sync the tracked chatgpt-codex profile into Gentle Shell's local config
# without overwriting other user profiles or touching auth.json.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
src="$here/profiles.json"
dest_dir="${GENTLE_PI_CONFIG_HOME:-$HOME/.gentle-shell/gentle-ai}"
dest="$dest_dir/profiles.json"

mkdir -p "$dest_dir"

if [ ! -f "$dest" ]; then
  cp "$src" "$dest"
  exit 0
fi

tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT

jq -s '
  .[0] as $cur | .[1] as $tpl |
  $cur * {
    kind: $tpl.kind,
    version: $tpl.version,
    active: ($cur.active // $tpl.active),
    profiles: (($cur.profiles // {}) + { "chatgpt-codex": $tpl.profiles["chatgpt-codex"] })
  }
' "$dest" "$src" > "$tmp"

mv "$tmp" "$dest"
