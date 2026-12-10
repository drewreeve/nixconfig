{
  # direnv loads a project's .envrc when you cd into it. nix-direnv adds a
  # cached `use flake`, so a project's devShell (and its language servers)
  # is on PATH without running `nix develop`, and survives garbage collection.
  # The fish hook is added automatically because programs.fish is enabled.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    # Don't print every exported variable on cd
    config.global.hide_env_diff = true;
  };
}
