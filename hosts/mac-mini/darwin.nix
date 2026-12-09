# System settings for the Mac mini, applied by nix-darwin.
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  # Determinate manages Nix itself
  nix.enable = false;

  system.primaryUser = "drew";
  users.users.drew.home = "/Users/drew";

  # Leave /etc/zshrc, /etc/zshenv and /etc/bashrc as they are: they hold the
  # Determinate installer's Nix setup
  programs.zsh.enable = false;
  programs.bash.enable = false;

  homebrew = {
    enable = true;
    casks = [
      "1password-cli"
      "appcleaner"
      "codex"
      "keepassxc"
      "orbstack"
      "rectangle-pro"
    ];
  };

  # The nix-darwin release this machine was first set up with. It decides
  # some defaults, so leave it as is even after upgrading.
  system.stateVersion = 7;
}
