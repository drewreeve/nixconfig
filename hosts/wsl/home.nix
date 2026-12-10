# Settings specific to NixOS on WSL.
{
  # Programs installed outside Nix: Claude Code's native installer puts it in
  # ~/.local/bin, where it updates itself. Same folders as on the Mac.
  home.sessionPath = [
    "$HOME/.local/bin"
    "$HOME/.cargo/bin"
    "$HOME/go/bin"
  ];

  # The home-manager release this machine was first set up with. It decides
  # some defaults, so leave it as is even after upgrading.
  home.stateVersion = "26.11";
}
