#!/usr/bin/env bash
# just update gets a merged bump into the marketplace folder, the plugin's
# checkout included. Works on throwaway repos in a temporary directory.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

export GIT_CONFIG_GLOBAL="$work/gitconfig" GIT_CONFIG_NOSYSTEM=1
git config --global user.name test
git config --global user.email test@example.invalid
git config --global init.defaultBranch main
git config --global protocol.file.allow always

git init --quiet "$work/skali-claude-plugin"
git -C "$work/skali-claude-plugin" commit --quiet --allow-empty -m first

git init --quiet "$work/marketplace"
cp "$repo/justfile" "$work/marketplace/"
git -C "$work/marketplace" submodule --quiet add ../skali-claude-plugin plugins/skali-dev
git -C "$work/marketplace" add justfile
git -C "$work/marketplace" commit --quiet -m first

git clone --quiet "$work/marketplace" "$work/folder"
just --justfile "$work/folder/justfile" setup

# a plugin merge, and the bump that pins it
git -C "$work/skali-claude-plugin" commit --quiet --allow-empty -m second
merged=$(git -C "$work/skali-claude-plugin" rev-parse HEAD)
git -C "$work/marketplace/plugins/skali-dev" pull --quiet
git -C "$work/marketplace" commit --quiet -am bump

cd "$work"
just --justfile "$work/folder/justfile" update

installed=$(git -C "$work/folder/plugins/skali-dev" rev-parse HEAD)
if [[ "$installed" != "$merged" ]]; then
    echo "FAIL just update: plugins/skali-dev is at $installed, not at the pinned $merged"
    exit 1
fi
echo "Update test passed."
