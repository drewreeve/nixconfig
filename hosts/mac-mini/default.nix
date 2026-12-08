# Settings specific to the Mac mini.
{
  imports = [ ./fish.nix ];

  home.username = "drew";
  home.homeDirectory = "/Users/drew";

  # The home-manager release this machine was first set up with. It decides
  # some defaults, so leave it as is even after upgrading.
  home.stateVersion = "26.11";
}
