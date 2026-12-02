{ pkgs, ... }:

{
  programs.gnome-shell = {
    enable = true;

    extensions = with pkgs.gnomeExtensions; [
      { package = caffeine; } # top-bar cup: keep the screen awake (movies, presentations)
      { package = dash-to-dock; } # the transparent dock at the bottom
      { package = appindicator; } # tray icons for apps that still use them
      # Switches GTK/shell/icon themes at sunrise/sunset and runs commands.
      # Settings (day/night themes, commands) are in app-settings.nix.
      {
        package = night-theme-switcher;
        id = "nightthemeswitcher@romainvigier.fr";
      }
      {
        package = user-themes;
        id = "user-theme@gnome-shell-extensions.gcampax.github.com";
      }
    ];
  };
}
