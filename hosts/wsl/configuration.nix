# System settings for NixOS on WSL, applied by nixos-rebuild.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  wsl.enable = true;
  # The image's default user, kept so a fresh install needs no user change
  wsl.defaultUser = "nixos";
  # Use the Windows NVIDIA driver: links the libraries WSL provides in
  # /usr/lib/wsl/lib (libcuda, nvidia-smi...) into /run/opengl-driver, where
  # Nix-built programs look for them. No Linux driver is needed.
  wsl.useWindowsDriver = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Each week, delete old generations of every profile (system, home-manager)
  # but keep the last 5 and any from the past 30 days, then the store paths
  # nothing points to any more. nh's cleaner replaces nix.gc, which can only
  # keep by age.
  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      dates = "weekly";
      extraArgs = "--keep 5 --keep-since 30d";
    };
  };
  # Deduplicate identical files in the store on a timer (safer than
  # auto-optimise-store, which does it on every build)
  nix.optimise.automatic = true;

  # Fish as the login shell. The system module is needed as well as
  # home-manager's, so fish is listed in /etc/shells and gets NixOS's paths
  programs.fish.enable = true;
  users.users.nixos.shell = pkgs.fish;

  # Start the user's systemd services at boot and keep them running while
  # logged out, so Rex's server and its sessions outlive the terminal
  users.users.nixos.linger = true;

  # Lets programs built for other Linux distributions run, by giving them the
  # dynamic linker they expect. Claude Code's native installer downloads one.
  programs.nix-ld.enable = true;

  # Docker running natively in WSL (the Mac uses OrbStack instead). Being in
  # the docker group lets the user run docker without sudo.
  virtualisation.docker.enable = true;
  users.users.nixos.extraGroups = [ "docker" ];

  # GPU access in containers: `docker run --device nvidia.com/gpu=all ...`.
  # The toolkit generates a CDI spec for the GPU at boot, and the module turns
  # on Docker's CDI support. The CDI spec itself brings in the Windows
  # driver's libraries and nvidia-smi from /usr/lib/wsl.
  hardware.nvidia-container-toolkit = {
    enable = true;
    # The driver comes from Windows (useWindowsDriver above), not a NixOS
    # module, so skip the check that one is installed
    suppressNvidiaDriverAssertion = true;
    # These would come from a Linux driver package, which WSL doesn't have
    mount-nvidia-executables = false;
    # NixOS disables this hook by default, but on WSL it's what puts
    # nvidia-smi on the container's PATH (linked from the driver store)
    disable-hooks = [ ];
  };
  # The toolkit module reads the driver from here regardless. Point it at the
  # Windows driver's libraries that NixOS-WSL links, rather than the default
  # Linux driver, which is unfree and wouldn't match the Windows one.
  hardware.nvidia.package = config.wsl.wslLib;

  # 1Password CLI (`op`), from Homebrew on the Mac. The module installs it with
  # the setgid wrapper it needs to talk to a 1Password desktop app. It's
  # unfree, so allow just this package.
  programs._1password.enable = true;
  nixpkgs.config.allowUnfreePredicate = pkg: lib.getName pkg == "1password-cli";

  # The NixOS release this machine was first set up with. It decides some
  # defaults, so leave it as is even after upgrading.
  system.stateVersion = "26.11";
}
