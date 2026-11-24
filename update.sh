#!/bin/sh
# Renders the formula for the latest pairtty release, from the .sha256 files the release publishes.
# Usage: update.sh [tag]   (default: the latest release). Needs curl and jq; GH_TOKEN is used when set.
# PAIRTTY_RELEASES_API replaces the GitHub API base for the releases, for a test server.
set -eu
repo="Shinyaigeek/pairtty"
here=$(cd "$(dirname "$0")" && pwd)
api="${PAIRTTY_RELEASES_API:-https://api.github.com/repos/$repo/releases}/${1:+tags/}${1:-latest}"
auth=${GH_TOKEN:+"Authorization: Bearer $GH_TOKEN"}
body=$(mktemp)
trap 'rm -f "$body"' EXIT
status=$(curl -fsSL ${auth:+-H "$auth"} -H "Accept: application/vnd.github+json" -o "$body" -w '%{http_code}' "$api") || {
  if [ "$status" = 404 ]; then
    echo "no release at $api: none is published yet, or the repository is private and GH_TOKEN cannot read it; the formula is unchanged"
    exit 0
  fi
  echo "$api answered HTTP $status" >&2
  exit 1
}
release=$(cat "$body")
tag=$(printf '%s' "$release" | jq -r .tag_name)
sum() {
  url=$(printf '%s' "$release" | jq -r --arg n "pairtty-$1.sha256" '.assets[] | select(.name == $n) | .url')
  [ -n "$url" ] || { echo "release $tag has no pairtty-$1.sha256" >&2; exit 1; }
  curl -fsSL ${auth:+-H "$auth"} -H "Accept: application/octet-stream" "$url" | cut -d ' ' -f 1
}
sh "$here/render.sh" "${tag#v}" "https://github.com/$repo/releases/download/$tag" \
  "$(sum linux-x64)" "$(sum linux-arm64)" "$(sum darwin-x64)" "$(sum darwin-arm64)"
