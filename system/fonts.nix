# System fonts: Ubuntu UI font, code font, emoji, CJK, Office-compatible, Nepali.
{ pkgs, lib, ... }:
let
  # Wrap a local font file (kept in ../fonts) as a font package (.ttf or .otf).
  localFont = name: file:
    let
      fileName = baseNameOf file;
      ext = lib.toLower (lib.last (lib.splitString "." fileName));
      dir = if ext == "otf" then "opentype" else "truetype";
    in
    pkgs.runCommand "${name}-font" { } ''
      install -Dm644 ${file} $out/share/fonts/${dir}/${fileName}
    '';
in
{
  fonts = {
    packages = with pkgs; [
      ubuntu-sans # the UI font (matches the Yaru theme)

      # Coverage: Latin, symbols, colour emoji, CJK
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-sans

      # Nerd Fonts: terminal font + prompt icons (starship)
      nerd-fonts.meslo-lg
      nerd-fonts.jetbrains-mono

      # Office compatibility (metric-compatible with Microsoft fonts)
      liberation_ttf # Arial, Times New Roman, Courier New
      carlito # Calibri
      caladea # Cambria

      # Nepali: Kalimati is Unicode; Preeti and Kantipur are legacy
      # ASCII-mapped fonts, so select them by name in documents.
      (localFont "kalimati" ../fonts/Kalimati.otf)
      (localFont "preeti" ../fonts/Preeti.otf)
      (localFont "kantipur" ../fonts/Kantipur.otf)
    ];

    # Preeti/Kantipur are intentionally NOT in these defaults: they would
    # turn normal text into garbage.
    fontconfig.defaultFonts = {
      sansSerif = [ "Ubuntu Sans" "Noto Sans" "Noto Sans Devanagari" ];
      serif = [ "Noto Serif" "Noto Serif Devanagari" ];
      monospace = [ "JetBrainsMono Nerd Font" "Noto Sans Mono" "Noto Sans Devanagari" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
