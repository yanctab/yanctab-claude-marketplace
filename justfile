# The recipes that every skali repo has, as far as a marketplace needs them.

# list the recipes
default:
    @just --list

# get the plugins in plugins/ at their pinned commits
setup:
    @git submodule sync --quiet && git submodule update --init

# check the manifest and the plugins it lists
lint:
    @scripts/lint.sh

# a marketplace has no program to test: the same check as lint
test: lint
