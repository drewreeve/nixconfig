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
