{
  programs.starship.enable = true;

  # Kept as TOML rather than Nix settings, for the schema-based editor
  # completions and to stay readable alongside starship's docs
  xdg.configFile."starship.toml".source = ../config/starship.toml;
}
