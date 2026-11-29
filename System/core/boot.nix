# ── System/core/boot.nix ───────────────────────────────────────────────────
# UEFI bootloader (systemd-boot) and a quiet, clean boot with a splash screen.
{ ... }:
{
  boot.loader = {
    systemd-boot = {
      enable = true;
      configurationLimit = 4; # keep the last four generations in the boot menu
      editor = false; # no kernel-command-line editing from the boot menu
    };

    efi = {
      canTouchEfiVariables = true; # allow NixOS to register itself in UEFI
      efiSysMountPoint = "/boot"; # where the EFI partition is mounted
    };

    # Boot menu timeout in seconds.
    timeout = 3;
  };

  # Quiet graphical boot: Plymouth splash, no scrolling kernel/initrd output.
  boot.plymouth.enable = true;
  boot.consoleLogLevel = 3; # only show errors on the console
  boot.kernelParams = [ "quiet" ]; # Plymouth adds "splash" itself
}
