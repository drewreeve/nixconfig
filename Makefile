# darwin-rebuild picks the configuration named after this Mac's
# LocalHostName (scutil --get LocalHostName), so `--flake .` is enough.
DARWIN_REBUILD := /run/current-system/sw/bin/darwin-rebuild

.PHONY: switch build update

# Apply the system and home configuration
switch:
	sudo $(DARWIN_REBUILD) switch --flake .

# Build without applying, to check the configuration evaluates and builds
build:
	$(DARWIN_REBUILD) build --flake .

# Move every flake input to its latest commit (then `make switch`)
update:
	nix flake update
