# Home-manager modules shared by every machine.
{
  imports = [
    ./atuin.nix
    ./direnv.nix
    ./fish.nix
    ./git.nix
    ./jj.nix
    ./neovim.nix
    ./packages.nix
    ./starship.nix
  ];
}
