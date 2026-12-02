{ ... }:
{
  imports = [
    ./shell/bash.nix # aliases, history, fastfetch in every new terminal
    ./shell/starship.nix # the prompt (Nerd Font symbols preset)
    ./shell/fastfetch.nix # system-info banner
    ./apps/packages.nix # user apps (LibreOffice)
    ./apps/hide-apps.nix # Hide unwanted apps 
    ./xdg.nix # user folders + file-dialog bookmarks
    ./wallpapers.nix # Assets/wallpapers -> ~/Pictures/Wallpapers
  ];
}
