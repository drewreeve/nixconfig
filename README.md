Nix experimentation!

## Setting up the Mac

Prerequisites:

- [Determinate Nix](https://docs.determinate.systems/). It manages Nix
  itself, so nix-darwin leaves Nix alone (`nix.enable = false`).
- [Homebrew](https://brew.sh/), for the casks in `hosts/mac-mini/darwin.nix`.
  nix-darwin manages what Homebrew installs but doesn't install Homebrew.
- The Xcode command line tools (`xcode-select --install`), for git and make.

The first switch runs darwin-rebuild straight from nix-darwin, since it isn't
installed yet:

```sh
git clone https://github.com/drewreeve/nixconfig ~/.nixconfig
sudo nix run github:nix-darwin/nix-darwin/nix-darwin-26.11#darwin-rebuild -- switch --flake ~/.nixconfig#mac-mini
```

After that, `make switch` applies changes. It picks the configuration named
after the Mac's `scutil --get LocalHostName`.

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

Git and jj sign with a key that stays on this machine. Create it, then add
the public key to GitHub as a Signing Key
([github.com/settings/ssh/new](https://github.com/settings/ssh/new), key type
"Signing Key"). Commits fail until the key exists.

```sh
ssh-keygen -t ed25519 -N '' -C "druwin-nixos git signing" -f ~/.ssh/id_ed25519_signing
cat ~/.ssh/id_ed25519_signing.pub
```
