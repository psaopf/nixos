{ config, pkgs, ... }:
{
  ### GPU (NVIDIA RTX 3060 Ti) ###

  # Latest mainline kernel; production driver (620.x) builds against it.
  # Fall back to pkgs.linuxPackages_6_12 (LTS) if a future bump breaks the driver.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Early KMS: load NVIDIA modules in initrd so the plymouth splash hands off
  # cleanly instead of falling back to a generic framebuffer mid-boot.
  boot.initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];

  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true; # Wine/Proton 32-bit titles
  };

  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.production;
    open = false;                    # proprietary module; true = open kernel module
    modesetting.enable = true;       # required for Wayland / proper VT handling
    powerManagement.enable = false;  # desktop: no suspend/resume power mgmt needed
    nvidiaSettings = true;
    nvidiaPersistenced = true;       # keeps driver state loaded, avoids init latency
  };

  # Coolbits 12 = fan control (4) + overclocking (8). X11 only.
  services.xserver.screenSection = ''
    Option "Coolbits" "12"
  '';

  programs.gamemode.enable = true;
}
