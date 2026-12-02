{ config, pkgs, ... }:

{
  imports = [
    ../common.nix
    ./hardware-configuration.nix

    ../../modules/gpu.nix      # NVIDIA RTX 3060 Ti, latest kernel, 32-bit GL, gamemode
    ../../modules/samba.nix
    ../../modules/nix_ld.nix
    ../../modules/esp32.nix
    ../../modules/webcam.nix   # defines my.webcam.enable (off by default)
    ../../modules/chessbud.nix # helper scripts + self-hosted GitHub runner
  ];

  networking.hostName = "desktop";

  # Webcam v4l2 tuning on plug-in. Set to true to turn it on.
  my.webcam.enable = false;

  # Desktop-only apps (shared ones are in modules/packages.nix)
  environment.systemPackages = with pkgs; [
    android-studio

    # gaming
    heroic
    mangohud
    wineWow64Packages.stable
    umu-launcher
  ];

  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 16 * 1024;  # MB
    priority = 1;      # lower than zram, so it's used last
  }];

  # No boot menu delay on the desktop.
  boot.loader.timeout = 0;

  # sched_ext scheduler via scx_loader (services.scx was removed upstream).
  # Switch at runtime with `scxctl`.
  services.scx-loader = {
    enable = true;
    config.default_sched = "scx_lavd";
  };

  # Secondary NTFS drive (desktop only); nofail keeps boot from hanging if it's disconnected
  fileSystems."/mnt/500GB" = {
    device = "/dev/disk/by-uuid/D62C9A422C9A1D95";
    fsType = "ntfs3";
    options = [ "force" "uid=1000" "gid=100" "nofail" ];
  };
}
