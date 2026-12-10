# Command-line tools, with their small configs.
{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  home.packages =
    with pkgs;
    [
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

      # Runtimes for Claude Code outside a project: python3 for its scripts
      # and some plugins' skills, node for npx (the Playwright plugin's MCP
      # server). Projects bring their own versions in a devShell.
      python3
      nodejs_26 # the current LTS; plain nodejs is still 24
      uv # and uvx, for Python tools and MCP servers

      # Cloudflare's CLI. Stable lags well behind: it's moving quickly towards 1.0
      unstable.cf
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      # macOS takes gnupg from Homebrew (homebrew.brews in the host's darwin.nix)
      gnupg
      # macOS has make from the Xcode command line tools
      gnumake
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
