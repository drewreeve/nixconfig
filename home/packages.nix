# Command-line tools, with their small configs.
{ lib, pkgs, ... }:
{
  home.packages = with pkgs; [
    age
    btop
    eza
    fd
    ffmpeg
    fzf
    lazygit
    restic
    ripgrep
    sops
    tree
    wget
  ]
  # macOS takes gnupg from Homebrew (homebrew.brews in the host's darwin.nix)
  ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [ gnupg ];

  programs.bat = {
    enable = true;
    # Built into bat since 0.25
    config.theme = "Catppuccin Mocha";
  };

  programs.gh = {
    enable = true;
    settings = {
      git_protocol = "https";
      prompt = "enabled";
      aliases.co = "pr checkout";
      telemetry = "disabled";
    };
    # ~/.gitconfig.local already points git at `gh auth git-credential`
    gitCredentialHelper.enable = false;
  };

  # Read by ripgrep and fd for searches anywhere under the home folder
  home.file.".ignore".text = ''
    .git/
    .hg/
    .jj/
    .svn/
  '';
}
