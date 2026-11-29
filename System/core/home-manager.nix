# ── System/core/home-manager.nix ────────────────────────────────────────────
# Integrated Home Manager: built and activated together with the system.
# The user config lives in ./Home (this repo's Home directory).
#
# "Integrated" (NixOS-module mode) means you never run `home-manager switch`
# yourself — `rebuild` does both in one go.
#
# Home Manager comes from a root CHANNEL named `home-manager` (no flakes):
#
#   sudo nix-channel --add \
#     https://github.com/nix-community/home-manager/archive/master.tar.gz home-manager
#   sudo nix-channel --update
#
# Why `master`: Home Manager's `release-26.11` branch did not exist yet when
# this was written (29 Nov 2026) and `master` is version 26.11, matching
# nixos-26.11. Once `release-26.11` exists, switch to it:
#
#   sudo nix-channel --add \
#     https://github.com/nix-community/home-manager/archive/release-26.11.tar.gz home-manager
#   sudo nix-channel --update
#
# `user` and `host` come from configuration.nix (`_module.args`) and are handed
# on to every Home Manager module through extraSpecialArgs.
{ user, host, ... }:
{
  imports = [ <home-manager/nixos> ];

  home-manager = {
    useGlobalPkgs = true; # reuse the system's nixpkgs (and its allowUnfree)
    useUserPackages = true; # home.packages install into /etc/profiles
    backupFileExtension = "backup"; # existing files are renamed to *.backup, never fatal
    overwriteBackup = true; # ...and an older *.backup is replaced instead of aborting

    extraSpecialArgs = { inherit user host; };

    # Load ../../Home/default.nix as this user's configuration.
    users.${user} = ../../Home;
  };
}
