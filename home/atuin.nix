{ inputs, pkgs, ... }:
{
  programs.atuin = {
    enable = true;
    # Stable has 18.24.8, older than the 18.26 this history database already
    # uses. Back to stable once 18.26 reaches it (backported in nixpkgs#597536).
    package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.atuin;

    # Keep fish's own up-arrow history
    flags = [ "--disable-up-arrow" ];

    settings = {
      sync_address = "https://atuin.lan.drewreeve.com";
      search_mode = "daemon-fuzzy";
      enter_accept = true;

      daemon = {
        enabled = true;
        autostart = true;
      };

      search.shells = "all";
      threads.enabled = true;
    };
  };
}
