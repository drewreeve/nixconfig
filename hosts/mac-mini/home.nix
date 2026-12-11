# Settings specific to the Mac mini.
{ config, pkgs, ... }:
let
  # A Secure Enclave key, made with `sc_auth create-ctk-identity`
  # The file in ~/.ssh is only a handle to it.
  signingKey = "${config.home.homeDirectory}/.ssh/id_ecdsa_sk_rk_rex-unattended-signing";
  # macOS's own ssh-keygen, which can reach the Secure Enclave through
  # ssh-keychain.dylib. The Nix one can't load it.
  sshKeygenEnclave = pkgs.writeShellScript "ssh-keygen-enclave" ''
    SSH_SK_PROVIDER=/usr/lib/ssh-keychain.dylib exec /usr/bin/ssh-keygen "$@"
  '';
in
{
  imports = [ ./fish.nix ];

  programs.git.settings = {
    user.signingkey = signingKey;
    gpg.ssh.program = "${sshKeygenEnclave}";
    commit.gpgsign = true;
  };
  programs.jujutsu.settings = {
    signing = {
      key = signingKey;
      backends.ssh.program = "${sshKeygenEnclave}";
    };
    revsets.git-sign-on-push = "~signed() & mine()";
  };

  # The home-manager release this machine was first set up with. It decides
  # some defaults, so leave it as is even after upgrading.
  home.stateVersion = "26.11";
}
