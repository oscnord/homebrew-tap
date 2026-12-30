#!/bin/bash
# Points the cask and the formula at the latest FramePeek release.
set -euo pipefail
cd "$(dirname "$0")"

release=$(gh release view --repo oscnord/FramePeek --json tagName,assets)
version=$(jq -r '.tagName | ltrimstr("v")' <<<"$release")

if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Unexpected version: $version" >&2
  exit 1
fi

digest() {
  jq -er --arg name "$1" \
    '.assets[] | select(.name == $name) | .digest | ltrimstr("sha256:")' <<<"$release"
}

set_release() {
  VERSION=$version SHA=$2 perl -pi -e '
    s/\d+\.\d+\.\d+/$ENV{VERSION}/g if /^\s*(version|url) "/;
    s/"[0-9a-f]{64}"/"$ENV{SHA}"/ if /^\s*sha256 /;
  ' "$1"
}

# The release exists for a while before its signed files are attached
if ! app=$(digest "FramePeek-$version.dmg") || ! cli=$(digest "framepeek-cli-$version.tar.gz"); then
  echo "FramePeek $version has no files yet"
  exit 0
fi

set_release Casks/framepeek.rb "$app"
set_release Formula/framepeek-cli.rb "$cli"
