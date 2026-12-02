{ pkgs, ... }:
{
  home.packages = with pkgs; [
    libreoffice # Writer / Calc
    android-tools
    filen-desktop
    zoom-us
    deluge
    rhythmbox
  ];
}
