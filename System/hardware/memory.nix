
{ ... }:
{
  # Compressed swap in RAM
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
  };

  # Disk swap overflow
  swapDevices = [
    { device = "/swapfile"; size = 4096; priority = 0; } # size is in MiB (= 4 GiB)
  ];

  boot.kernel.sysctl = {
    "vm.swappiness" = 100; # let the kernel use zram readily
    "vm.page-cluster" = 0; # no swap readahead (good for zram)
  };
#Earlyoom
  services.earlyoom = {
    enable = true;
    enableNotifications = true; # tell you which app was killed
    freeMemThreshold = 5;
    freeSwapThreshold = 40;
  };
}
