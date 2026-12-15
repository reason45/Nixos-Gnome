# Dell Latitude 5410 (i5-10210U, Intel UHD, 8 GB RAM).
{ pkgs, ... }:
{
  # ── CPU and firmware ──────────────────────────────────────────────────────
  hardware.enableRedistributableFirmware = true;
  hardware.cpu.intel.updateMicrocode = true;
  services.thermald.enable = true;

  # ── Graphics and hardware video decode ────────────────────────────────────
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [ intel-media-driver ];
  };
  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";

  # ── Audio ─────────────────────────────────────────────────────────────────
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # ── Battery, Bluetooth, firmware updates, SSD, disk health ────────────────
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
  services.smartd = {
    enable = true;
    notifications.systembus-notify.enable = true;
  };

  # ── Memory: zram + swapfile + earlyoom ────────────────────────────────────
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };
  swapDevices = [
    { device = "/swapfile"; size = 4096; priority = 0; } # MiB (= 4 GiB)
  ];
  boot.kernel.sysctl = {
    "vm.swappiness" = 100; # let the kernel use zram readily
    "vm.page-cluster" = 0; # no swap readahead (good for zram)
  };
  services.earlyoom = {
    enable = true;
    enableNotifications = true; # tell you which app was killed
    freeMemThreshold = 5;
    freeSwapThreshold = 40;
  };
}
