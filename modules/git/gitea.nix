{
  pkgs,
  lib,
  config,
  ...
}:
let
  cfg = config.dotfiles.git.gitea;
  inherit (config.dotfiles.git) signing;

  # JSON is YAML, and gt reads hosts.yml as YAML.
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

  # gt signs with the agent key whose fingerprint hosts.yml names, and the key
  # that signs commits changes with the agent, so each run writes hosts.yml
  # for it. config.yml stays where gt keeps it.
  gt = pkgs.writeShellApplication {
    name = "gt";
    runtimeInputs = [
      pkgs.coreutils
      pkgs.gnused
      pkgs.openssh
    ];
    text = ''
      key=$(${config.programs.git.settings.gpg.ssh.defaultKeyCommand})
      fingerprint=$(ssh-keygen -lf - <<<"''${key#key::}" | cut -d' ' -f2)
      dir=''${XDG_RUNTIME_DIR:-''${TMPDIR:-/tmp}}/gitea-cli/''${fingerprint//\//_}
      umask 077
      mkdir -p "$dir" "${config.xdg.configHome}/gitea-cli"
      printf '%s\n' '${settings}' | sed "s|@fingerprint@|$fingerprint|" >"$dir/hosts.yml"
      ln -sfn "${config.xdg.configHome}/gitea-cli/config.yml" "$dir/config.yml"
      GITEA_CLI_CONFIG_DIR=$dir exec ${lib.getExe' pkgs.gitea-cli "gt"} "$@"
    '';
  };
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

        gt signs each API request from the SSH agent with the key that signs
        commits (see `dotfiles.git.signing.key`), so no token is stored and a
        key forwarded into an SSH session signs in there. Gitea accepts the
        signature once that public key is an SSH key of `user`'s account.

        A wrapper rewrites `hosts.yml` on every run, so `gt auth login` and
        `gt config set --host` do not persist while this is set.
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
        assertion = signing.key != null && signing.format == "ssh";
        message = "dotfiles.git.gitea signs in with an SSH dotfiles.git.signing.key.";
      }
    ];

    home.sessionVariables.GITEA_CLI_HOST = cfg.host;
    home.packages = [ (lib.hiPrio gt) ];
  };
}
