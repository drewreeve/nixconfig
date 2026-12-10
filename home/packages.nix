# Command-line tools, with their small configs.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    age
    eza
    fd
    ffmpeg
    fzf
    gnupg
    lazygit
    restic
    ripgrep
    sops
    tree
    wget
  ];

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
