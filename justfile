# The recipes that every skali repo has, as far as a marketplace needs them.

# list the recipes
default:
    @just --list

# get the plugins in plugins/ at their pinned commits
setup:
    @git submodule sync --quiet && git submodule update --init

# get the merged main and its pinned plugins: for the folder Claude Code has added
update:
    git pull
    just setup

# check the manifest and the plugins it lists
lint:
    @scripts/lint.sh

# check the manifest, and that the recipes do what they say
test: lint
    @for t in tests/test-*.sh; do "$t" || exit 1; done
