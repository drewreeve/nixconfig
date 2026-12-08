# Home-manager modules shared by every machine.
{
  imports = [
    ./fish.nix
    ./git.nix
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # Let home-manager install and manage itself.
  programs.home-manager.enable = true;
}
