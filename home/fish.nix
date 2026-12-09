{
  programs.fish = {
    enable = true;

    interactiveShellInit = ''
      set -g fish_greeting
    '';

    shellAbbrs = {
      e = "$EDITOR";
      cat = "bat";

      # Ansible
      ave = {
        setCursor = true;
        expansion = ''ansible-vault encrypt_string --stdin-name "%"'';
      };
      avr = {
        setCursor = true;
        expansion = ''ansible localhost -m debug -a var="%"'';
      };

      # Git
      g = "git";
      gc = "git commit";
      gp = "git push";
      gpl = "git push --force-with-lease";
      gd = "git diff";

      # Mise
      mr = {
        setCursor = true;
        expansion = "mise run %";
      };
    };

    functions.mkcd = {
      description = "Create directory and cd into it";
      body = ''
        mkdir $argv[1]
        cd $argv[1]
      '';
    };
  };

  # fzf binds ctrl-t, alt-c and ctrl-r. It loads from conf.d, before atuin's
  # hook in config.fish, so atuin's ctrl-r wins. Until fzf is set up by
  # home-manager.
  xdg.configFile."fish/conf.d/fzf.fish".text = ''
    status is-interactive; or return

    if type -q fzf
      set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --exclude .git'
      fzf --fish | source
    end
  '';
}
