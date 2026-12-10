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

  # Nix's fish, as installed by home-manager, allowed as a login shell. This
  # path goes through /etc/static into the store, so it doesn't wait on
  # /run/current-system, which is recreated at each boot. Set it with
  # `chsh -s /etc/profiles/per-user/drew/bin/fish`. Homebrew's fish stays
  # allowed too, as the way back.
  environment.shells = [
    "/etc/profiles/per-user/drew/bin/fish"
    "/opt/homebrew/bin/fish"
  ];

  # Fish completions from home-manager's packages. nix-darwin's fish module
  # would link these, but it's turned off along with zsh and bash
  environment.pathsToLink = [ "/share/fish" ];

  homebrew = {
    enable = true;
    # Homebrew's GnuPG is the better-trodden build on macOS (pinentry-mac,
    # smart cards, gpg-agent)
    brews = [ "gnupg" ];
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
