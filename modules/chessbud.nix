{ config, lib, pkgs, ... }:
{
  ### CHESSBUD (desktop only) ###

  # `see` launcher for the ChessBud helper script.
  environment.systemPackages = [
    (pkgs.writeShellScriptBin "see" ''exec /home/p/Scripts/ChessBud/chessbud/see "$@"'')
  ];

  # `watch recording.cbrec` in a game's folder opens the outline viewer on it.
  # Hides procps' watch in interactive shells; `command watch` still runs that one.
  # Point it at the main checkout once the outline branch is merged.
  environment.shellAliases = {
    watch = "/home/p/Scripts/ChessBud/chessbud/bench/watch";
  };

  # Self-hosted GitHub Actions runner. Token lives in secrets/ (gitignored).
  services.github-runners.chessbud = {
    enable = true;
    url = "https://github.com/psaopf/chessbud";
    tokenFile = "/etc/nixos/secrets/github-runner-chessbud";
    name = "chessbud-desktop";
    extraLabels = [ "chessbud" ];
    replace = true;
    user = "p";
    extraPackages = with pkgs; [ jdk17 nix python3 ];
    extraEnvironment = {
      JAVA_HOME = "${pkgs.jdk17}";
      ANDROID_HOME = "/home/p/Android/Sdk";
      CHESSBUD_CI_HOME = "/var/lib/github-runner/chessbud/home";
      NIX_PATH = "nixpkgs=${pkgs.path}";
      LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.zlib}/lib";
      RECORDINGS = "/mnt/500GB/ChessBud/games";
      BENCH_THREADS = "12";
      TEST_FORKS = "4";
    };
    serviceOverrides = {
      ProtectHome = "read-only";
      # ProtectSystem = "strict" makes /mnt read-only: the publish job writes the builds and latest.json here
      ReadWritePaths = [ "/mnt/500GB/ChessBud/app" "/mnt/500GB/ChessBud/firmware" ];
      RestrictNamespaces = false;
      PrivateUsers = false;
      SystemCallFilter = lib.mkForce [ ];
    };
  };
}
