#!/usr/bin/env bash
# The version of skali is written in the plugin's manifest only, so the
# marketplace's entry for it has none that could differ.
set -euo pipefail
cd "$(dirname "$0")/.."

if ! jq -e '.plugins[] | select(.name == "skali") | has("version") | not' .claude-plugin/marketplace.json > /dev/null; then
    echo "FAIL the skali entry has a version of its own: the plugin's manifest is the only place for it"
    exit 1
fi
echo "Manifest test passed."
