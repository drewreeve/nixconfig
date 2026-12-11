# The rebuild command picks the configuration named after the machine's
# hostname (scutil --get LocalHostName on the Mac), so `--flake .` is enough.
ifeq ($(shell uname),Darwin)
REBUILD := /run/current-system/sw/bin/darwin-rebuild
else
REBUILD := nixos-rebuild
endif

.PHONY: switch build update clean clean-dry

# Apply the system and home configuration
switch:
	sudo $(REBUILD) switch --flake .

# Build without applying, to check the configuration evaluates and builds
build:
	$(REBUILD) build --flake .

# Move every flake input to its latest commit (then `make switch`)
update:
	nix flake update

# Delete old generations of every profile (system, home-manager), keeping the
# last 5 and any from the past 30 days, then the store paths nothing uses.
# nh asks for sudo itself.
clean:
	nh clean all --keep 5 --keep-since 30d

# Show what `make clean` would delete, without deleting anything
clean-dry:
	nh clean all --keep 5 --keep-since 30d --dry
