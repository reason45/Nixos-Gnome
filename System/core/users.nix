# ── System/core/users.nix ──────────────────────────────────────────────────
# Your login account. The login name comes from `user` in configuration.nix.
{ user, ... }:
{
  users.users.${user} = {
    isNormalUser = true; # a real person, not a system service
    description = "Sanjaya Wosti"; # display name shown on the login screen
    extraGroups = [
      "networkmanager" # manage Wi-Fi without a password prompt
      "wheel" # allowed to use sudo
      "video" # backlight and graphics devices
      "audio" # sound devices
    ];
  };
}
