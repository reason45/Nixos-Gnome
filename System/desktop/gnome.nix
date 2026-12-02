{ pkgs, lib, ... }:
{
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true; 
  
  # Enable autologin
  services.displayManager.autoLogin = {
    enable = true;
    user = "sanzay";
  };

  # Core apps we don't want.
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour # first-login tour
    gnome-user-docs # help manual
    epiphany # GNOME Web — Firefox is the browser
    gnome-contacts
    gnome-logs
    gnome-connections # remote desktop client
    baobab # Disk Usage Analyzer
    gnome-maps
    yelp # help viewer
    decibels
    gnome-music
  ];

  environment.systemPackages = with pkgs; [
    bibata-cursors
  ];
  programs.dconf.profiles.gdm.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        cursor-theme = "Bibata-Modern-Ice";
        cursor-size = lib.gvariant.mkUint32 24;
      };
    }
  ];
}
