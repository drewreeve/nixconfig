# Home-manager modules shared by every machine.
{
  imports = [
    ./atuin.nix
    ./fish.nix
    ./git.nix
    ./starship.nix
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
}
