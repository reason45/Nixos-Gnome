{ ... }:
{
  # Printing (CUPS) #Uncomment if you want printing (Kept commented for later use)
  # services.printing.enable = true;
  # services.avahi = {
  #  enable = true;
  #  nssmdns4 = true;
  #  openFirewall = false;
  #   };
  # Vendor drivers, only if a printer needs one (needs `pkgs` in the module
  # arguments): services.printing.drivers = [ pkgs.hplip ];  # HP
  
  programs.nix-ld.enable = true;   # nix-ld: lets pre-built, NON-Nix Linux programs run

  # Flatpak (apps not packaged in nixpkgs; add flathub with
  #   flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo):
  # services.flatpak.enable = true;
}
