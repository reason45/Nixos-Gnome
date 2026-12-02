{ ... }:
{
  programs.starship = {
    enable = true; # also hooks starship into bash
    presets = [ "nerd-font-symbols" ];
  };
}
