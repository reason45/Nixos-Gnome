# ── System/desktop/default.nix ──────────────────────────────────────────────
# niri + Dux Modular Shell (DMS) session. Branch-owned: replaces gnome.nix and
# ibus.nix of the GNOME branch.
{ ... }:
{
  imports = [
    ./niri.nix # niri itself + session plumbing + lid handling
    ./dux.nix # DMS shell, Dux greeter, Dux search/calendar/files, autologin
    ./fcitx5.nix # Nepali input method (replaces ibus)
    ./theming.nix # icons, cursor, GTK defaults
  ];
}
