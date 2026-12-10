# Nushell, installed but not the login shell. Home Manager also adds the
# starship, atuin and direnv hooks to its config.
{ inputs, pkgs, ... }:
let
  unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.nushell = {
    enable = true;
    # Stable is usually a release behind. Nushell is pre-1.0 and releases
    # every few weeks, often with breaking changes, so the completions below
    # come from unstable too, to match.
    package = unstable.nushell;

    settings.show_banner = false;

    extraConfig = ''
      # Git completions from nushell/nu_scripts
      use ${unstable.nu_scripts}/share/nu_scripts/custom-completions/git/git-completions.nu *
    '';
  };
}
