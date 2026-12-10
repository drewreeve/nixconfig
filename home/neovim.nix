{
  config,
  lib,
  pkgs,
  ...
}:
{
  # Neovim, used as the editor by git, `e` and anything else that reads
  # $EDITOR or $VISUAL. defaultEditor sets $EDITOR; $VISUAL is set to match.
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    # init.lua comes from config/nvim. Pass Home Manager's own settings to
    # neovim when it starts instead of writing them to ~/.config/nvim/init.lua
    sideloadInitLua = true;

    # Tools only neovim can see (they are added to its PATH, not the shell's)
    extraPackages = [
      # nvim-treesitter downloads and compiles language parsers
      pkgs.tree-sitter
      # Snacks' file and text pickers
      pkgs.ripgrep
      pkgs.fd
    ]
    # macOS has a compiler and curl from the Xcode command line tools
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      pkgs.gcc
      pkgs.curl
    ];
  };
  home.sessionVariables.VISUAL = "nvim";

  # Language servers, linters and formatters for files edited outside a
  # project: config files, shell scripts, Nix. On the normal PATH rather than
  # in extraPackages so Claude Code's LSP plugins and shell can use them too.
  # Language-specific tooling (Python, Node, Go...) comes from each project's
  # devShell through direnv.
  home.packages = with pkgs; [
    bash-language-server
    lua-language-server
    nixd
    nixfmt
    shellcheck # bashls diagnostics
    shfmt
    stylua
    taplo # TOML LSP and formatter
    vscode-langservers-extracted # jsonls
    yaml-language-server
  ];

  # Link ~/.config/nvim to config/nvim in this repo's checkout rather than to a
  # read-only copy in the Nix store, so neovim can update nvim-pack-lock.json
  # and edits take effect without a rebuild. Assumes the repo is at ~/.nixconfig.
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.nixconfig/config/nvim";
}
