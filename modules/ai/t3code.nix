{
  lib,
  pkgs,
  config,
  ...
}:
let
  t3 = config.dotfiles.ai.t3code;
in
{
  options.dotfiles.ai.t3code = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = ''
        Run the T3 Code server as a systemd user service, so the T3 Code phone
        app and other devices can drive the coding agents on this machine.

        The server listens on every interface and accepts only devices paired
        with `t3 pair`. For access from outside the LAN, run `t3 connect` once
        and restart the service. Linux only.
      '';
    };

    package = lib.mkPackageOption pkgs "t3code" { };

    port = lib.mkOption {
      type = lib.types.port;
      default = 3773;
      description = "Port for the HTTP and WebSocket server.";
    };
  };

  config = lib.mkIf (config.unmango.ai.enable && t3.enable && pkgs.stdenv.hostPlatform.isLinux) {
    home.packages = [ t3.package ];

    systemd.user.services.t3code = {
      Unit = {
        Description = "T3 Code server";
        Documentation = [ "https://github.com/pingdotgg/t3code/blob/main/docs/user/remote-access.md" ];
        After = [ "network-online.target" ];
        Wants = [ "network-online.target" ];
      };

      Service = {
        WorkingDirectory = config.home.homeDirectory;

        # A user unit inherits no login shell PATH, and the agents come from the profile.
        Environment = [
          "PATH=${config.home.profileDirectory}/bin:/run/wrappers/bin:/run/current-system/sw/bin"
        ];

        ExecStart = lib.escapeShellArgs [
          (lib.getExe' t3.package "t3")
          "serve"
          "--lan"
          "--no-browser"
          "--port"
          (toString t3.port)
        ];

        # stdout carries a one-time admin pairing URL on every start; `t3 pair` makes one on demand.
        StandardOutput = "null";
        StandardError = "journal";

        Restart = "always";
        RestartSec = 10;

        # From upstream's `t3 service install` unit (v0.1.17).
        # The agents run in this cgroup: the server stops them itself, and one OOM kill leaves the rest running.
        KillMode = "mixed";
        OOMPolicy = "continue";
        OOMScoreAdjust = 100;
        CPUWeight = 1000;
        IOWeight = 1000;
        MemoryLow = "1536M";
      };

      Install.WantedBy = [ "default.target" ];
    };
  };
}
