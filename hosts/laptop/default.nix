{ config, pkgs, ... }:

{
  imports = [
    ../common.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "laptop";

  # Safety net: 3-second timeout allows rollback if an update fails
  boot.loader.timeout = 3;

  # Kernel: nixpkgs default (no override), for power management / C-states.

  # Native Intel power management (SpeedStep / HWP)
  services.power-profiles-daemon.enable = true;

  # Intel thermal daemon: throttles smoothly before the firmware hard-throttles.
  services.thermald.enable = true;

  # sched_ext left off (default): not worth the overhead on the 2-core / 4-thread CPU.
}
