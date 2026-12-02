
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./System
  ];
  networking.hostName = "latitude-5410";
  
  # Keyboard layout (GNOME Wayland reads this as its default layout).
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
  system.stateVersion = "26.11";
}
