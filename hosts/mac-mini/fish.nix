{
  # Runs before the other conf.d files, which look for tools on PATH when they
  # load. Once those tools are set up by home-manager, this can move into
  # programs.fish.shellInit.
  xdg.configFile."fish/conf.d/00env.fish".text = ''
    # Don't automatically activate mise as it causes homebrew paths to move
    # ahead of the mise ones. Must be a universal variable as otherwise the
    # vendor script gets loaded before this file sets the variable
    set -Ux MISE_FISH_AUTO_ACTIVATE 0

    if test -e /opt/homebrew/bin/brew
      /opt/homebrew/bin/brew shellenv | source
    end

    fish_add_path --global \
      $HOME/.local/bin \
      $HOME/.cargo/bin \
      $HOME/go/bin
  '';

  # Nix's own environment. Homebrew's fish loads the installer's copy of this
  # from its conf.d, but Nix's fish doesn't. Same name, so Homebrew's fish
  # loads this one in its place, at the same point.
  xdg.configFile."fish/conf.d/nix.fish".text = ''
    if test -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
      source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
    end

    # Packages from home-manager, ahead of the rest of Nix. nix-darwin's shell
    # setup would add these, but it's turned off (see darwin.nix)
    fish_add_path --global /etc/profiles/per-user/$USER/bin

    # nix-darwin's commands, such as darwin-rebuild
    fish_add_path --global --append /run/current-system/sw/bin
  '';

  # OrbStack's docker, kubectl and orb, added to the end of PATH by
  # OrbStack's own script so any change OrbStack makes to it still applies
  programs.fish.shellInit = ''
    source ~/.orbstack/shell/init2.fish 2>/dev/null; or true
  '';
}
