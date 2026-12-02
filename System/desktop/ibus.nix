{ pkgs, ... }:
{
  i18n.inputMethod = {
    enable = true;
    type = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ m17n ]; # m17n provides Nepali (ne)
  };
  programs.dconf.profiles.user.databases = [
    {
      settings."desktop/ibus/general".preload-engines = [
        "xkb:us::eng" # plain US English keyboard
        "m17n:ne:trad-ttf" # Nepali (traditional layout)
      ];
    }
  ];
}
