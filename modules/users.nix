{ config, pkgs, ... }:
{
  ### USERS ###
  # Host-specific groups (e.g. dialout for ESP32) are added in their own modules.

  users.users.p = {
    isNormalUser = true;
    description = "p";
    extraGroups = [ "networkmanager" "wheel" "openrazer" "kvm" ];
  };

  # Rust reimplementation of sudo (Ubuntu's default since 25.10); same `sudo` command.
  security.sudo.enable = false;
  security.sudo-rs.enable = true;
}
