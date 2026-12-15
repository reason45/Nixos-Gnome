{ ... }:
{
  imports = [
    ./theme.nix # Yaru (Ubuntu) theme, icons, fonts, cursor, light/dark switching
    ./gnome.nix # extensions, dock, input, power, privacy, app settings
    ./wallpaper.nix # random wallpaper from ~/Pictures/Wallpapers
    ./update-check.nix # daily "updates available" notification
    ./shell.nix # bash, starship, fastfetch
    ./apps.nix # user apps + hidden launchers
    ./xdg.nix # user folders + file-dialog bookmarks
  ];

  home.stateVersion = "26.11";
}
