# ── Home/core/apps/hide-apps.nix ────────────────────────────────────────────
# Hide launcher entries via user-level XDG desktop entries.
#
#  1. hiddenApps (option): IDs get a `Hidden=true` stub (ignored completely).
#     Only for apps never opened or used as a handler.
#  2. LibreOffice sub-apps: copies of the real entries with `NoDisplay=true`,
#     so they vanish from launchers but still work as default handlers
#     (impress handles .pptx).
#
# LibreOffice itself is installed in apps/packages.nix.
{ pkgs, lib, config, ... }:

let
  libreofficeHidden = [ "startcenter" "base" "draw" "impress" "math" "xsltfilter" ];

  libreofficeEntries = pkgs.runCommand "libreoffice-hidden-entries" { } ''
    mkdir -p $out
    for id in ${toString libreofficeHidden}; do
      sed -e '/^NoDisplay=/d' \
          -e 's/^\[Desktop Entry\]$/&\nNoDisplay=true/' \
          ${pkgs.libreoffice}/share/applications/$id.desktop > $out/$id.desktop
    done
  '';

  entry = id: "applications/${id}.desktop";
in
{
  options.hiddenApps = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [ ];
    example = [ "org.gnome.Characters" ];
    description = "Desktop entry IDs (without .desktop) to hide from launchers completely.";
  };

  config.xdg.dataFile =
    lib.genAttrs (map entry config.hiddenApps) (_: {
      text = "[Desktop Entry]\nType=Application\nHidden=true\n";
    })
    // lib.genAttrs (map entry libreofficeHidden) (path: {
      source = "${libreofficeEntries}/${baseNameOf path}";
    });
}
