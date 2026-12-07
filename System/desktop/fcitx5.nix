# ── System/desktop/fcitx5.nix ───────────────────────────────────────────────
# Input method (Nepali / Devanagari via m17n). Replaces ibus: GNOME integrated
# ibus itself, niri does not. Started by XDG autostart, with a fallback
# spawn-at-startup in config.kdl.
{ pkgs, ... }:
{
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [ fcitx5-m17n ];

      # Ctrl+Space switches US <-> Nepali. Super+Space is taken by the DMS
      # launcher (niri binds it before any input method sees it).
      settings.globalOptions."Hotkey/TriggerKeys"."0" = "Control+space";

      # Declarative profile (written to /etc/xdg/fcitx5/profile). A hand-made
      # ~/.config/fcitx5/profile overrides it, so delete that file.
      settings.inputMethod = {
        GroupOrder."0" = "Default";
        "Groups/0" = {
          Name = "Default";
          "Default Layout" = "us";
          DefaultIM = "m17n_ne_trad-ttf";
        };
        "Groups/0/Items/0".Name = "keyboard-us";
        "Groups/0/Items/1".Name = "m17n_ne_trad-ttf";
      };
    };
  };
}
