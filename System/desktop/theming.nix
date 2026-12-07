# ── System/desktop/theming.nix ──────────────────────────────────────────────
# Baseline only. DMS owns the live palette (matugen: GTK, Qt, terminals) and
# light/dark switching, so no gtk-theme / color-scheme is forced here.
{ pkgs, lib, ... }:
{
  programs.dconf.enable = true;

  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        icon-theme = "Papirus-Dark";
        cursor-theme = "Bibata-Modern-Ice";
        # Compact: 11 instead of 12 (niri runs the panel at scale 1.33).
        font-name = "Inter 11";
        document-font-name = "Inter 11";
        monospace-font-name = "JetBrainsMono Nerd Font 11";
        # GSettings type is int32: plain numbers are ambiguous for GVariant.
        cursor-size = lib.gvariant.mkInt32 20;
      };
    }
  ];

  environment.systemPackages = with pkgs; [
    adw-gtk3 # GTK3 dynamic theming (dms doctor warns without it)
    papirus-icon-theme
    bibata-cursors
  ];

  environment.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "20";
  };
}
