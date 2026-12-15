# Random wallpaper from ~/Pictures/Wallpapers.
# Nothing is shipped with the config: drop your own images into that folder
# (jpg, jpeg, png, webp, bmp). An empty folder is fine; the wallpaper is simply
# left alone.
#
#   • Change right now:   systemctl --user start random-wallpaper
#   • Stop the rotation:  remove the timer below (or set `interval` very high).
{ config, lib, pkgs, ... }:
let
  dir = "${config.home.homeDirectory}/Pictures/Wallpapers";
  interval = "4min"; # e.g. "30min" or "1h" for a calmer desktop

  pickWallpaper = pkgs.writeShellScript "random-wallpaper" ''
    set -euo pipefail

    mapfile -t images < <(
      ${pkgs.findutils}/bin/find -L "${dir}" -type f \
        \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' \
           -o -iname '*.webp' -o -iname '*.bmp' \) \
        | ${pkgs.coreutils}/bin/shuf
    )
    [ "''${#images[@]}" -gt 0 ] || exit 0

    current="$(${pkgs.glib}/bin/gsettings get org.gnome.desktop.background picture-uri \
      | ${pkgs.coreutils}/bin/tr -d "'")"

    # First shuffled image that differs from the current one (if there is only
    # one image, it is reused).
    for image in "''${images[@]}"; do
      uri="$(${pkgs.python3}/bin/python3 -c \
        'import pathlib, sys; print(pathlib.Path(sys.argv[1]).as_uri())' "$image")"
      [ "$uri" != "$current" ] && break
    done

    # Same picture for light and dark mode.
    ${pkgs.glib}/bin/gsettings set org.gnome.desktop.background picture-uri "$uri"
    ${pkgs.glib}/bin/gsettings set org.gnome.desktop.background picture-uri-dark "$uri"
  '';
in
{
  # Make sure the folder exists so you can just drop files into it.
  home.activation.createWallpaperDir = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "${dir}"
  '';

  dconf.settings."org/gnome/desktop/background".picture-options = "zoom";

  systemd.user.services.random-wallpaper = {
    Unit = {
      Description = "Choose a random GNOME wallpaper";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      Type = "oneshot";
      ExecStart = "${pickWallpaper}";
    };
  };

  systemd.user.timers.random-wallpaper = {
    Unit.Description = "Change GNOME wallpaper every ${interval}";
    Timer = {
      OnStartupSec = "0";
      OnUnitActiveSec = interval;
      Unit = "random-wallpaper.service";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
