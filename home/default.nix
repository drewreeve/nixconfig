# Home-manager modules shared by every machine.
{
  imports = [ ./git.nix ];

  # Let home-manager install and manage itself.
  programs.home-manager.enable = true;
}
