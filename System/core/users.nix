{ ... }:
{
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
}
