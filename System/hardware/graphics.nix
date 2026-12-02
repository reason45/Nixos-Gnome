# Intel UHD (Comet Lake) graphics and hardware video decode.
{ pkgs, ... }:
{
  hardware.graphics = {
    enable = true; 
    extraPackages = with pkgs; [ intel-media-driver ];
  };
  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
}
