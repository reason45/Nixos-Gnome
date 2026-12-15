{ ... }:
{
  networking.networkmanager.enable = true;

  # Lets pre-built, non-Nix Linux programs run.
  programs.nix-ld.enable = true;

  # ── Optional, kept for later ──────────────────────────────────────────────
  # Printing:
  #   services.printing.enable = true;
  #   services.avahi = { enable = true; nssmdns4 = true; openFirewall = false; };
  #   services.printing.drivers = [ pkgs.hplip ];   # HP (add `pkgs` to the args)
  # Flatpak:
  #   services.flatpak.enable = true;
  #   then: flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
}
