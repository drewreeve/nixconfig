# System settings for NixOS on WSL, applied by nixos-rebuild.
{ pkgs, ... }:
{
  wsl.enable = true;
  # The image's default user, kept so a fresh install needs no user change
  wsl.defaultUser = "nixos";
  # Use the Windows NVIDIA driver: links the libraries WSL provides in
  # /usr/lib/wsl/lib (libcuda, nvidia-smi...) into /run/opengl-driver, where
  # Nix-built programs look for them. No Linux driver is needed.
  wsl.useWindowsDriver = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Fish as the login shell. The system module is needed as well as
  # home-manager's, so fish is listed in /etc/shells and gets NixOS's paths
  programs.fish.enable = true;
  users.users.nixos.shell = pkgs.fish;

  # Start the user's systemd services at boot and keep them running while
  # logged out, so Rex's server and its sessions outlive the terminal
  users.users.nixos.linger = true;

  # Lets programs built for other Linux distributions run, by giving them the
  # dynamic linker they expect. Claude Code's native installer downloads one.
  programs.nix-ld.enable = true;

  # The NixOS release this machine was first set up with. It decides some
  # defaults, so leave it as is even after upgrading.
  system.stateVersion = "26.11";
}
