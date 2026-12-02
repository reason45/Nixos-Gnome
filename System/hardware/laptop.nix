
{ ... }:
{
  services.upower = {
    enable = true;
    percentageLow = 15;
    percentageCritical = 7;
    percentageAction = 4;
    criticalPowerAction = "PowerOff";
  };

  services.power-profiles-daemon.enable = true;
  hardware.bluetooth.enable = true;
  services.fwupd.enable = true;
  services.fstrim.enable = true;
#Smart check
  services.smartd = {
    enable = true;
    notifications.systembus-notify.enable = true;
  };
}
