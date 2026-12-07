# ── Home/desktop/niri/gnome-apps.nix ────────────────────────────────────────
# Preferences carried over from the GNOME setup that still apply on niri,
# because they belong to GTK/GNOME apps (GNOME Text Editor, Nautilus, Papers,
# file dialogs), not to the GNOME Shell. Shell-only things (dock, extensions,
# Night Theme Switcher, hot corners, favourite apps) are NOT carried over:
# niri and DMS own those (see config.kdl and Home/desktop/dms).
{ lib, ... }:
let
  g = lib.hm.gvariant;
in
{
  dconf.settings = {
    # GNOME Text Editor (apps.nix).
    "org/gnome/TextEditor" = {
      show-line-numbers = true;
      highlight-current-line = true;
      auto-indent = true;
      restore-session = false;
    };

    # Privacy: don't remember recent files; clean trash and temp files.
    # (Read by GTK apps and file dialogs through the GNOME schema.)
    "org/gnome/desktop/privacy" = {
      remember-recent-files = false;
      remove-old-trash-files = true;
      remove-old-temp-files = true;
      old-files-age = g.mkUint32 5;
    };
  };
}
