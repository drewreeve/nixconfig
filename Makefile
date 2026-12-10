# The rebuild command picks the configuration named after the machine's
# hostname (scutil --get LocalHostName on the Mac), so `--flake .` is enough.
ifeq ($(shell uname),Darwin)
REBUILD := /run/current-system/sw/bin/darwin-rebuild
else
REBUILD := nixos-rebuild
endif

.PHONY: switch build update

# Apply the system and home configuration
switch:
	sudo $(REBUILD) switch --flake .

# Build without applying, to check the configuration evaluates and builds
build:
	$(REBUILD) build --flake .

# Move every flake input to its latest commit (then `make switch`)
update:
	nix flake update
