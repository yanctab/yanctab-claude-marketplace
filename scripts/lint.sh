#!/usr/bin/env bash
# Checks the manifest, and that each local plugin it lists is a pinned
# submodule. Works in a fresh checkout, without the submodules.
set -euo pipefail
cd "$(dirname "$0")/.."

manifest=.claude-plugin/marketplace.json
errors=0
problem() {
    echo "FAIL $1"
    errors=$((errors + 1))
}

for file in "$manifest" .skali.json; do
    jq -e . "$file" > /dev/null || { problem "$file is not JSON"; exit 1; }
done
jq -e '.plugins | (map(.name) | length == (unique | length)) and all(.[]; .name and .source)' "$manifest" > /dev/null ||
    problem "each plugin needs a source and a name of its own"

while IFS= read -r path; do
    path=${path#./}
    [[ "$(git ls-files --stage -- "$path" | cut -d' ' -f1)" == 160000 ]] || problem "$path is not a submodule"
    git config --file .gitmodules --get-regexp '^submodule\..*\.path$' | grep -qF " $path" ||
        problem "$path has no address in .gitmodules"
done < <(jq -r '.plugins[].source | strings' "$manifest")

[[ $errors -eq 0 ]] || exit 1
echo "Lint passed."
