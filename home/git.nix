{
  programs.git = {
    enable = true;

    settings = {
      user = {
        name = "Drew Reeve";
        email = "dru.reeve@gmail.com";
        signingkey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKzCvDYbBhQReFUW60WX8abSOWbQav72LVV9Llm+AJJ2";
      };
      gpg.format = "ssh";

      alias = {
        ci = "commit";
        co = "checkout";
        aa = "add --all";
        ap = "add --patch";
        ca = "commit --amend";
        st = "status -sb";
        lg = "log --graph --oneline";
      };

      branch.sort = "-committerdate";
      commit.verbose = true;
      diff = {
        algorithm = "histogram";
        colorMoved = "plain";
      };
      init.defaultBranch = "main";
      rebase.autosquash = true;
      push.autoSetupRemote = true;
      merge.conflictstyle = "zdiff3";

      url."https://github.com/".insteadOf = [
        "git@github.com:"
        "ssh://git@github.com/"
      ];
    };

    # Machine-specific settings that stay out of this repo
    includes = [ { path = "~/.gitconfig.local"; } ];

    ignores = [
      # macos
      ".DS_Store"

      # vim
      "[._]*.sw[a-p]"
      "[._]sw[a-p]"
      "Session.vim"
      ".netrwhist"
      "*~"

      # mise
      "mise.local.toml"
      ".mise.local.toml"
      "mise.*.local.toml"
      ".mise.*.local.toml"
      "**/mise/config.local.toml"
      "**/mise/config.*.local.toml"
      "mise.local.lock"
      "mise.*.local.lock"

      # direnv
      ".direnv/"

      # nix
      "result"
      "result-*"

      # ansible-lint's per-project cache
      ".ansible/"

      ".env"
      "node_modules"

      # claude
      "CLAUDE.local.md"
      ".claude/*.local.*"
    ];
  };
}
