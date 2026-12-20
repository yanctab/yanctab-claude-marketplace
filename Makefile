# Makefile

.PHONY: submodules submodules-latest help install

## help - show available targets
help:
	@grep -E '^## [a-zA-Z_-]+ - ' Makefile | awk 'BEGIN {FS=" - "} {printf "  %-15s %s\n", substr($$1, 4), $$2}'

## submodules - init and update all plugin submodules to their pinned commits
submodules:
	git submodule update --init plugins/*

## submodules-latest - init and update all plugin submodules to their latest commits
submodules-latest:
	git submodule update --init --remote plugins/*

## install - run install in every local -dev plugin directory
install: submodules-latest
	@jq -r '.plugins[] | select(.name | endswith("-dev")) | select(.source | type == "string") | .source' .claude-plugin/marketplace.json \
	  | while IFS= read -r dir; do \
	      if [ -f "$$dir/Makefile" ]; then \
	        $(MAKE) -C "$$dir" install; \
	      elif [ -f "$$dir/justfile" ]; then \
	        just --justfile "$$dir/justfile" --working-directory "$$dir" install; \
	      else \
	        echo "skip $$dir: no Makefile or justfile"; \
	      fi; \
	    done
