{ ... }:
{
  nixpkgs.config.allowUnfree = true;  #Allow unfree software
  documentation.nixos.enable = false; #Disable Documentation

  nix.settings = {
    experimental-features = [ "nix-command" ];

    # Keep big rebuilds from running out of memory on an 8 GB machine.
    cores = 4; 
    max-jobs = 2;

    # Disk-space safety:
    min-free = 2 * 1024 * 1024 * 1024; # 2 GiB
    max-free = 6 * 1024 * 1024 * 1024; # 6 GiB
  };

  # Run the Nix daemon at idle priority so rebuilds don't make the desktop lag.
  nix.daemonCPUSchedPolicy = "idle";
  nix.daemonIOSchedClass = "idle";

  # Weekly garbage collection. Generations older than 21 days are deleted.
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };

  # After every GC, rebuild the boot menu.
  systemd.services.nix-gc.serviceConfig.ExecStartPost =
    "/run/current-system/bin/switch-to-configuration boot";

  # Deduplicate identical files in the store (saves disk, not RAM).
  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };
}
