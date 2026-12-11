{ inputs, pkgs, ... }:
{
  programs.jujutsu = {
    enable = true;
    # Stable is usually a release behind, and this machine's repos are already
    # on a newer jj. jj is pre-1.0 and releases monthly.
    package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.jujutsu;
    settings = {
      user = {
        name = "Drew Reeve";
        email = "dru.reeve@gmail.com";
      };

      # Nearest bookmarked ancestors, including the commit itself
      revset-aliases."closest_bookmark(to)" = "heads(::to & bookmarks())";

      # Move the closest bookmark to the current commit
      aliases.tug = [
        "bookmark"
        "move"
        "--from"
        "closest_bookmark(@-)"
        "--to"
        "@-"
      ];

      # Sign lazily: the key and signing on push are set per machine, in its
      # host module or in ~/.config/jj/conf.d/local.toml
      signing = {
        behavior = "drop";
        backend = "ssh";
      };

      ui.default-command = "log";
    };
  };
}
