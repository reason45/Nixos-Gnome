# ── Home/desktop/default.nix ────────────────────────────────────────────────
# niri + DMS user session. Branch-owned: replaces Home/desktop/gnome/*.
{ ... }:
{
  imports = [
    ./niri/niri.nix # live links: niri config.kdl + DMS settings
    ./niri/apps.nix # the few apps niri does not bring (terminal, viewers, mpv)
    ./niri/mimeapps.nix # "open with" defaults per file type
    ./niri/hidden-apps.nix # launcher entries to hide
    ./niri/gnome-apps.nix # GNOME app preferences kept (text editor, privacy)
  ];
}
