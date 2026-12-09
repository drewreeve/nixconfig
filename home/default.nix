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

  # Let home-manager install and manage itself.
  programs.home-manager.enable = true;
}
