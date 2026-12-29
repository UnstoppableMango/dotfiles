{
  pkgs,
  lib,
  config,
  ...
}:
let
  cfg = config.dotfiles.git.gitea;
  signingKey = config.dotfiles.git.signing.key;

  # gt finds the agent key by fingerprint, which only ssh-keygen computes.
  # JSON is YAML, and gt reads hosts.yml as YAML.
  hosts =
    pkgs.runCommand "gitea-cli-hosts.yml"
      {
        nativeBuildInputs = [ pkgs.openssh ];
        key = signingKey;
        settings = builtins.toJSON {
          version = "1";
          hosts.${cfg.host} = {
            inherit (cfg) user;
            git_protocol = cfg.gitProtocol;
            users.${cfg.user} = {
              auth_method = "httpsign";
              ssh_agent = true;
              ssh_key_fingerprint = "@fingerprint@";
            };
          }
          // lib.optionalAttrs (cfg.sshHost != null) { ssh_host = cfg.sshHost; };
        };
      }
      ''
        fingerprint=$(ssh-keygen -lf - <<<"$key" | cut -d' ' -f2)
        echo "''${settings/@fingerprint@/$fingerprint}" >$out
      '';
in
{
  options.dotfiles.git.gitea = {
    host = lib.mkOption {
      type = with lib.types; nullOr str;
      default = null;
      example = "https://gitea.example.com";
      description = ''
        Gitea instance that gt, the Gitea CLI, uses by default and signs in to
        as `user`. Null leaves gt unconfigured, to `gt auth login`.

        gt signs each API request with `dotfiles.git.signing.key` from the SSH
        agent, so no token is stored. Gitea accepts the signature once that
        public key is an SSH key of `user`'s account.

        The generated `hosts.yml` is read-only, so `gt auth login` and
        `gt config set --host` fail while this is set.
      '';
    };

    user = lib.mkOption {
      type = lib.types.str;
      description = "Login on `host` that owns the signing key.";
    };

    sshHost = lib.mkOption {
      type = with lib.types; nullOr str;
      default = null;
      example = "gitea.example.lan:2222";
      description = ''
        Host and optional port of `host`'s SSH server, when it is not the web
        host on port 22. gt resolves a repository from an SSH remote only when
        the remote names this host.
      '';
    };

    gitProtocol = lib.mkOption {
      type = lib.types.enum [
        "https"
        "ssh"
      ];
      default = "https";
      description = "Protocol of the remotes `gt repo clone` and `gt pr checkout` add.";
    };
  };

  config = lib.mkIf (config.dotfiles.git.enable && cfg.host != null) {
    assertions = [
      {
        assertion = signingKey != null && config.dotfiles.git.signing.format == "ssh";
        message = "dotfiles.git.gitea signs in with an SSH dotfiles.git.signing.key.";
      }
    ];

    home.sessionVariables.GITEA_CLI_HOST = cfg.host;
    xdg.configFile."gitea-cli/hosts.yml".source = hosts;
  };
}
