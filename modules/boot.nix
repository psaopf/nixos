{ config, pkgs, ... }:
{
  ### BOOT / KERNEL (shared) ###
  # (boot.initrd.systemd.enable / boot.initrd.verbose removed: scripted initrd is gone,
  #  systemd initrd is the only one now.)
  # Per-host (see hosts/*/default.nix): loader timeout, kernel package,
  # sched_ext, power daemon, GPU initrd modules.

  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.graceful = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;

  boot.kernelParams = [
    "quiet"
    "splash"
    "loglevel=0"
    "systemd.show_status=false"
    "rd.udev.log_level=3"
    "udev.log_priority=3"
  ];
  boot.consoleLogLevel = 0;

  boot.plymouth.enable = true; # gives a clean splash screen instead of a wall of text

  ### PERFORMANCE ###

  zramSwap = {
    enable = true;
    memoryPercent = 100;
  };

  # Tuned for zram: swapping to compressed RAM is cheap, so swap eagerly and
  # skip readahead (it only helps on spinning/real disks).
  boot.kernel.sysctl = {
    "vm.swappiness" = 180;
    "vm.page-cluster" = 0;
    "vm.watermark_boost_factor" = 0;
    "vm.watermark_scale_factor" = 125;
  };

  services.fstrim.enable = true;

  # Don't hold up boot waiting for the network to be fully online.
  systemd.services.NetworkManager-wait-online.enable = false;

  # Under memory pressure, kill the runaway app instead of freezing the desktop.
  systemd.oomd.enableUserSlices = true;
}
