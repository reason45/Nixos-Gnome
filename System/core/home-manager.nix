{ ... }:
{
  imports = [ <home-manager/nixos> ];
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "backup";
    overwriteBackup = true;

    # Load ../../Home/default.nix as this user's configuration.
    users.sanzay = ../../Home;
  };
}
