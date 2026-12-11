Nix experimentation!

## Setting up NixOS on WSL

On a fresh [NixOS-WSL](https://github.com/nix-community/NixOS-WSL) image,
which has no git and doesn't have flakes turned on yet:

```sh
nix-shell -p git --run 'git clone https://github.com/drewreeve/nixconfig ~/.nixconfig'
cd ~/.nixconfig
sudo nixos-rebuild switch --flake . --option experimental-features 'nix-command flakes'
```

Then run `wsl -t NixOS` from Windows and reopen the distro to start in fish.
After that, `make switch` applies changes.

Claude Code comes from Anthropic's native installer rather than Nix, so it
can update itself. Install it, then add Rex's skill and hook for it (neither
is managed by Nix):

```sh
curl -fsSL https://claude.ai/install.sh | bash
rex skill setup --agent claude --session-naming
```
