# Ubuntu look: Yaru GTK + GNOME Shell theme and Yaru icons (including the
# Ubuntu folder icons). Night Theme Switcher flips light/dark at sunrise/sunset.
{ lib, pkgs, ... }:
let
  g = lib.hm.gvariant;

  # "" = classic Ubuntu orange. Other accents: bark, blue, magenta, olive,
  # prussiangreen, purple, red, sage, viridian, yellow.
  accent = "";

  light = if accent == "" then "Yaru" else "Yaru-${accent}";
  dark = "${light}-dark";

  # GNOME accent colour used by libadwaita apps (Files, Settings, …) so they
  # match the Yaru accent.
  gnomeAccent =
    {
      "" = "orange";
      bark = "orange";
      sage = "green";
      olive = "green";
      viridian = "teal";
      prussiangreen = "teal";
      blue = "blue";
      purple = "purple";
      magenta = "pink";
      red = "red";
      yellow = "yellow";
    }.${accent};

  cursor = {
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  # Yaru icon themes have the same names as the GTK themes (Yaru, Yaru-dark, …).
  setTheme = mode: name: pkgs.writeShellScript "set-${mode}-theme" ''
    set -e
    ${pkgs.glib}/bin/gsettings set org.gnome.desktop.interface gtk-theme '${name}'
    ${pkgs.glib}/bin/gsettings set org.gnome.desktop.interface icon-theme '${name}'
    ${pkgs.glib}/bin/gsettings set org.gnome.desktop.interface color-scheme 'prefer-${mode}'
    ${pkgs.dconf}/bin/dconf write /org/gnome/shell/extensions/user-theme/name "'${name}'"
  '';

  nts = "org/gnome/shell/extensions/nightthemeswitcher";
in
{
  home.packages = [ pkgs.yaru-theme ];

  home.sessionVariables = {
    XCURSOR_THEME = cursor.name;
    XCURSOR_SIZE = toString cursor.size;
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      font-name = "Ubuntu Sans 11";
      document-font-name = "Ubuntu Sans 11";
      monospace-font-name = "JetBrainsMono Nerd Font 12";
      cursor-theme = cursor.name;
      cursor-size = g.mkUint32 cursor.size;
      show-battery-percentage = true;
      enable-hot-corners = true;

      # Initial theme; Night Theme Switcher changes these at sunrise/sunset.
      gtk-theme = light;
      icon-theme = light;
      color-scheme = "prefer-light";
      accent-color = gnomeAccent;
    };

    "org/gnome/desktop/wm/preferences".titlebar-font = "Ubuntu Sans Bold 11";

    # Requires the User Themes extension (enabled in gnome.nix).
    "org/gnome/shell/extensions/user-theme".name = light;

    # Plain app grid: no folders.
    "org/gnome/desktop/app-folders".folder-children = g.mkEmptyArray g.type.string;

    # Sunrise/sunset for your fixed location (Butwal).
    "${nts}/time".manual-schedule = false;
    "${nts}/location" = {
      manual-location = true;
      latitude = 28.048561867461615;
      longitude = 81.6167;
    };
    "${nts}/color-scheme" = {
      day = "prefer-light";
      night = "prefer-dark";
    };
    "${nts}/accent-color" = {
      day = gnomeAccent;
      night = gnomeAccent;
    };
    "${nts}/commands" = {
      enabled = true;
      sunrise-commands = [ "${setTheme "light" light}" ];
      sunset-commands = [ "${setTheme "dark" dark}" ];
    };
  };
}
