{ config, pkgs, ... }:
{
  ### PACKAGES (both hosts) ###
  # Desktop-only apps live in hosts/desktop/default.nix.

  # Peripherals
  hardware.openrazer.enable = true;

  # Mullvad daemon + desktop GUI.
  services.mullvad-vpn = {
    enable = true;
    gui.enable = true;
  };

  programs.java = {
    enable = true;
    package = pkgs.jdk17;   # same as CI; sets JAVA_HOME and puts java on PATH
  };

  environment.systemPackages = with pkgs; [
    # terminal
    alacritty   # Rust GPU terminal, replaces ghostty (no tabs: use windows)
    bottom      # Rust system monitor (`btm`), replaces btop

    # peripherals
    razergenie  # openrazer GUI (no tray daemon); polychromatic/openrgb dropped
    snapshot    # GNOME camera app (Rust), replaces cheese

    # comms
    discord

    # dev (Zed editor is installed via home-manager in modules/zed.nix)
    python3
    ffmpeg
    android-tools
    opencode

    # media
    vlc

    # internet
    rqbit       # Rust torrent client; `rqbit server start ~/Downloads`, web UI on localhost:3030

    # tools
    ferrishot   # Rust screenshot tool, replaces flameshot

    # office
    libreoffice-qt
  ];
}