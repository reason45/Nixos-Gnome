# GNOME, the login screen and Nepali input.
{ pkgs, lib, ... }:
{
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.displayManager.autoLogin = {
    enable = true;
    user = "sanzay";
  };

  # GNOME apps we don't want.
  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    gnome-user-docs
    epiphany # GNOME Web; Firefox is the browser
    gnome-contacts
    gnome-logs
    gnome-connections
    baobab
    gnome-maps
    yelp
    decibels
    gnome-music
  ];

  # Cursor theme, also used on the GDM login screen.
  environment.systemPackages = with pkgs; [ bibata-cursors ];
  programs.dconf.profiles.gdm.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        cursor-theme = "Bibata-Modern-Ice";
        cursor-size = lib.gvariant.mkUint32 24;
      };
    }
  ];

  # Nepali typing (m17n provides the "ne" layouts).
  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ m17n ];
  };
  programs.dconf.profiles.user.databases = [
    {
      settings."desktop/ibus/general".preload-engines = [
        "xkb:us::eng"
        "m17n:ne:trad-ttf"
      ];
    }
  ];
}
