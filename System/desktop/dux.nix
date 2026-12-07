# ── System/desktop/dux.nix ──────────────────────────────────────────────────
# Dux Labs ecosystem (26.11 names; the old dms-*/dsearch names are only
# deprecated aliases):
#   shell    programs.dux-shell      bar, launcher, notifications, lock, weather
#   greeter  services.displayManager.dux-greeter   (greetd based, replaces GDM)
#   search   programs.dux-search     file index used by the DMS launcher
#   calendar programs.dux-calendar   calendar app + reminders (no khal needed)
#   files    programs.dux-files      file manager (replaces Nautilus)
# User settings: Home/desktop/dms/*.json (linked live by Home/desktop/niri/niri.nix).
{ ... }:
let
  user = "sanzay";
in
{
  programs.dux-shell = {
    enable = true;
    systemd.enable = true; # dms.service follows the graphical session
  };

  programs.dux-search = {
    enable = true;
    systemd.enable = true; # keeps the file index fresh
  };

  programs.dux-calendar = {
    enable = true;
    systemd.enable = true; # event reminders
  };

  programs.dux-files = {
    enable = true;
    portal.enable = true; # registers the file-chooser backend (switch it on in
                          # Dux Files: Settings > General > "Use Dux Files for open and save dialogs")
  };

  # ── Login: Dux greeter + autologin (same behaviour as your GDM setup) ─────
  services.displayManager = {
    dux-greeter = {
      enable = true;
      compositor.name = "niri"; # niri must be installed via NixOS (it is, niri.nix)
      configHome = "/home/${user}"; # syncs your DMS theme with the greeter
      configFiles = [ "/home/${user}/.config/dms/settings.json" ];
    };

    autoLogin = {
      enable = true; # set to false to always see the greeter at boot
      inherit user;
    };
    defaultSession = "niri"; # required for autologin
  };
}
