# Login account, and Home Manager (loaded as a NixOS module from the channel).
{ ... }:
{
  imports = [ <home-manager/nixos> ];

  users.users.sanzay = {
    isNormalUser = true;
    description = "Sanjaya Wosti";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
    ];
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    overwriteBackup = true;
    users.sanzay = ../home;
  };
}
