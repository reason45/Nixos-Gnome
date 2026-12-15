# Index of all system modules.
{ ... }:
{
  imports = [
    ./boot.nix # bootloader, kernel, quiet boot
    ./nix.nix # nix settings, garbage collection
    ./locale.nix # timezone, language, hardware clock
    ./users.nix # login account + Home Manager
    ./services.nix # networking, nix-ld, optional printing
    ./hardware.nix # Dell Latitude 5410: graphics, CPU, memory, audio, laptop
    ./desktop.nix # GNOME, GDM, Nepali input
    ./fonts.nix # system fonts
    ./firefox.nix # Firefox + policies
    ./git.nix # git identity
  ];
}
