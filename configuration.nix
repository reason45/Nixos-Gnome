# /etc/nixos/configuration.nix — entry point.
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./system
  ];

  networking.hostName = "latitude-5410";

  # Keyboard layout (GNOME on Wayland reads this as its default layout).
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  system.stateVersion = "26.11";
}
