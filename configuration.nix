
{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./System
  ];
  networking.hostName = "latitude-5410";
  
  # Default keyboard layout (TTY and login). niri has its own layout in
  # Home/desktop/niri/config.kdl; Nepali is switched by fcitx5 (Ctrl+Space).
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };
  system.stateVersion = "26.11";
}
