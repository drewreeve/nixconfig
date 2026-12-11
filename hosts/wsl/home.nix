# Settings specific to NixOS on WSL.
{
  config,
  inputs,
  pkgs,
  ...
}:
let
  unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
  signingKey = "${config.home.homeDirectory}/.ssh/id_ed25519_signing";
in
{
  imports = [ inputs.rex.homeManagerModules.default ];

  # yt-dlp from unstable: sites break it often, and stable's fixes lag
  home.packages = [ unstable.yt-dlp ];

  # A personal Rex server, as the systemd user service `rex`, reachable over
  # Rex's built-in Tailscale. After a change here, run
  # `systemctl --user restart rex`: home-manager doesn't restart it.
  services.rex = {
    enable = true;
    tailscale = {
      enable = true;
      hostname = "druwin-nixos";
    };
    # WSL's network has an MTU of 1280, and without this TLS over the
    # tailnet hangs
    environment.TS_DEBUG_MTU = "1200";
  };

  # home-manager writes ~/.ssh/config only when this is on, and the Rex
  # module adds its SSH fallback (the xterm-rex terminfo) to it
  programs.ssh = {
    enable = true;
    # Leave ssh's own defaults rather than home-manager's copies of them
    enableDefaultConfig = false;
  };

  # Signing with a key kept on this machine. It's added to GitHub as its
  # own Signing Key, so it can be revoked on its own. Create it
  # once; see the README.
  programs.git.settings = {
    user.signingkey = signingKey;
    commit.gpgsign = true;
  };
  programs.jujutsu.settings = {
    signing.key = signingKey;
    revsets.git-sign-on-push = "~signed() & mine()";
  };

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
