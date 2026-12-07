# ── Home/desktop/niri/apps.nix ──────────────────────────────────────────────
# Only what niri + DMS do not already bring. File manager, calendar and file
# search come from the Dux modules (System/desktop/dux.nix); LibreOffice is
# shared (Home/core/apps/packages.nix).
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    alacritty # terminal
    loupe # image viewer
    papers # PDF viewer
    gnome-text-editor # text editor
    brightnessctl # fallback for the brightness keys in config.kdl
  ];

  # mpv with Intel iHD VA-API hardware decode (System/hardware/graphics.nix).
  programs.mpv = {
    enable = true;
    config.hwdec = "vaapi";
  };
}
