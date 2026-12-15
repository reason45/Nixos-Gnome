# GNOME session settings (everything except theme and wallpaper).
{ lib, pkgs, ... }:
let
  g = lib.hm.gvariant;

  # Fixed GNOME Weather location: Butwal, Nepal.
  butwal = g.mkVariant (
    g.mkTuple [
      (g.mkUint32 2)
      (g.mkVariant (
        g.mkTuple [
          "Butwal"
          ""
          false
          [ (g.mkTuple [ 0.48346667477794125 1.4564493355212362 ]) ]
          (g.mkEmptyArray (g.type.tupleOf [ g.type.double g.type.double ]))
        ]
      ))
    ]
  );
in
{
  # ── Shell extensions ──────────────────────────────────────────────────────
  programs.gnome-shell = {
    enable = true;
    extensions = with pkgs.gnomeExtensions; [
      { package = caffeine; } # top-bar cup: keep the screen awake
      { package = dash-to-dock; } # the dock
      { package = appindicator; } # tray icons
      {
        package = night-theme-switcher; # light/dark at sunrise/sunset (theme.nix)
        id = "nightthemeswitcher@romainvigier.fr";
      }
      {
        package = user-themes; # lets the Yaru shell theme load (theme.nix)
        id = "user-theme@gnome-shell-extensions.gcampax.github.com";
      }
    ];
  };

  dconf.settings = {
    # ── Shell, dock, favourites ─────────────────────────────────────────────
    "org/gnome/shell" = {
      disable-user-extensions = false;
      always-show-log-out = true;
      favorite-apps = [
        "firefox.desktop"
        "org.gnome.Nautilus.desktop"
        "org.gnome.Console.desktop"
        "org.gnome.TextEditor.desktop"
        "org.gnome.SystemMonitor.desktop"
      ];
    };

    "org/gnome/shell/extensions/dash-to-dock" = {
      transparency-mode = "FIXED";
      background-opacity = 0.3;
      show-trash = false;
      # Ubuntu-style dock on the left edge: uncomment these.
      # dock-position = "LEFT";
      # extend-height = true;
      # dock-fixed = true;
    };

    "org/gnome/desktop/sound".allow-volume-above-100-percent = false;

    # ── Privacy and housekeeping ────────────────────────────────────────────
    "org/gnome/desktop/privacy" = {
      remember-recent-files = false;
      remove-old-trash-files = true;
      remove-old-temp-files = true;
      old-files-age = g.mkUint32 5;
    };

    # ── Input ───────────────────────────────────────────────────────────────
    "org/gnome/desktop/peripherals/touchpad" = {
      tap-to-click = true;
      natural-scroll = true;
      disable-while-typing = true;
      send-events = "disabled-on-external-mouse";
    };
    "org/gnome/desktop/input-sources".sources = [
      (g.mkTuple [ "xkb" "us" ])
      (g.mkTuple [ "ibus" "m17n:ne:trad-ttf" ])
    ];

    # ── Power ───────────────────────────────────────────────────────────────
    "org/gnome/desktop/session".idle-delay = g.mkUint32 300; # blank after 5 min
    "org/gnome/desktop/screensaver" = {
      lock-enabled = true;
      lock-delay = g.mkUint32 0;
    };
    "org/gnome/settings-daemon/plugins/power" = {
      sleep-inactive-ac-type = "suspend";
      sleep-inactive-ac-timeout = 720; # 12 min
      sleep-inactive-battery-type = "suspend";
      sleep-inactive-battery-timeout = 720;
      idle-dim = false;
      ambient-enabled = false;
    };
    "org/gnome/settings-daemon/plugins/color" = {
      night-light-enabled = true;
      night-light-schedule-automatic = true;
    };

    # ── Apps ────────────────────────────────────────────────────────────────
    "org/gnome/TextEditor" = {
      show-line-numbers = true;
      highlight-current-line = true;
      auto-indent = true;
      restore-session = false;
    };

    "org/gnome/Console" = {
      theme = "auto";
      use-system-font = false;
      custom-font = "JetBrainsMono Nerd Font 12";
      font-scale = 1.0;
      scrollback-lines = g.mkInt64 10000;
      ignore-scrollback-limit = false;
      audible-bell = false;
      visual-bell = false;
      transparency = false;
      restore-window-size = true;
      software-flow-control = false;
    };

    "org/gnome/Weather".locations = [ butwal ];
    "org/gnome/shell/weather" = {
      automatic-location = false;
      locations = [ butwal ];
    };
    "org/gnome/GWeather4".temperature-unit = "centigrade";
  };
}
