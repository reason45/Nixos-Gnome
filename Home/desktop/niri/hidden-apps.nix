# ── Home/desktop/niri/hidden-apps.nix ───────────────────────────────────────
# niri-only launcher entries to hide. The mechanism (and the LibreOffice
# entries) is in Home/core/apps/hide-apps.nix.
{ ... }:
{
  hiddenApps = [
    # Fcitx5
    "org.fcitx.Fcitx5"
    "org.fcitx.fcitx5-config-qt"
    "fcitx5-configtool"
    "kbd-layout-viewer5"
    "org.fcitx.fcitx5-migrator"
    "fcitx5-wayland-launcher"
    "org.fcitx.fcitx5-qt5-gui-wrapper"
    "org.fcitx.fcitx5-qt6-gui-wrapper"
    "kcm_fcitx5"
  ];
}
