{ config, pkgs, ... }:
{
  ### NIX STORE MAINTENANCE ###

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    # Avoids "download buffer is full" stalls when fetching big inputs (nixpkgs).
    download-buffer-size = 256 * 1024 * 1024;
  };

  # Dedupe the store on a timer instead of on every build (auto-optimise-store
  # hashes every new path inline and slows rebuilds down).
  nix.optimise.automatic = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
    persistent = true; # catch up if the machine was off at the scheduled time
  };

  # Keep the desktop responsive while a rebuild compiles in the background.
  nix.daemonCPUSchedPolicy = "idle";
  nix.daemonIOSchedClass = "idle";
}
