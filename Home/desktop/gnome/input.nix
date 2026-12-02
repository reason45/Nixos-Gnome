{ lib, ... }:
{
  dconf.settings = {
    "org/gnome/desktop/peripherals/touchpad" = {
      tap-to-click = true; # tap = click
      natural-scroll = true; # two-finger scroll like a phone
      disable-while-typing = true; # palm protection
      send-events = "disabled-on-external-mouse";
    };

    "org/gnome/desktop/input-sources".sources = [
      (lib.hm.gvariant.mkTuple [ "xkb" "us" ])
      (lib.hm.gvariant.mkTuple [ "ibus" "m17n:ne:trad-ttf" ])
    ];
  };
}
