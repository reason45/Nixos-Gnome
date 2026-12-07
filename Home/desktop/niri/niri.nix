# ── Home/desktop/niri/niri.nix ──────────────────────────────────────────────
# Live (out-of-store) links, not store copies. The files stay in this repo, so
#   * niri and DMS can write to them (Settings pages, "First Time Setup"),
#   * every change DMS makes shows up in `git diff`,
#   * editing them needs no rebuild (niri reloads config.kdl by itself).
#
# Requirement: the repo must be writable by your user:
#   sudo chown -R sanzay /etc/nixos
#
# NOT managed on purpose (DMS generates and rewrites them):
#   ~/.config/niri/dms/*.kdl           colors, layout, binds, window rules
#   ~/.config/dms/session.json         state (wallpaper, light/dark)
#   ~/.config/dms/firefox.css, dms-colors.json, _firstlaunch, _changelog-*
{ config, lib, ... }:
let
  repo = "/etc/nixos"; # where this repo is checked out
  live = path: config.lib.file.mkOutOfStoreSymlink "${repo}/Home/desktop/${path}";
in
{
  xdg.configFile = {
    "niri/config.kdl".source = live "niri/config.kdl";
    "dms/settings.json".source = live "dms/settings.json";
    "dms/clsettings.json".source = live "dms/clsettings.json";
  };

  # Folder that screenshot-path in config.kdl saves to.
  home.activation.niriRuntimeDirs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p "$HOME/Pictures/Screenshots"
  '';
}
