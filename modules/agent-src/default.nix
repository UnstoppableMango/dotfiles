{ config, lib, ... }:
let
  cfg = config.dotfiles.agentSrc;
in
{
  options.dotfiles.agentSrc = {
    enable = lib.mkEnableOption "a checkout root for AI agents, kept apart from the human one";

    path = lib.mkOption {
      type = lib.types.str;
      default = "src/.agents";
      description = ''
        The agent checkout root, relative to the home directory. Under the
        human checkout root by default, so agents still read its AGENTS.md.
      '';
    };

    repositories = lib.mkOption {
      type = with lib.types; listOf str;
      default = [ ];
      example = [ "github.com/UnstoppableMango/dotfiles" ];
      description = ''
        Repositories as `<host>/<owner>/<repo>`. Each becomes a nix2git
        repository at `<path>/<host>/<owner>/<repo>` with `origin` at
        `https://<host>/<owner>/<repo>.git`.
      '';
    };

    context = lib.mkOption {
      type = with lib.types; nullOr path;
      default = ./AGENTS.md;
      description = "Written to `<path>/AGENTS.md`, with a `CLAUDE.md` pointing at it. Null writes nothing.";
    };
  };

  config = lib.mkIf cfg.enable {
    nix2git = {
      enable = true;
      repositories = lib.genAttrs' cfg.repositories (
        repo: lib.nameValuePair "${cfg.path}/${repo}" { remotes.origin.url = "https://${repo}.git"; }
      );
    };

    home.file = lib.mkIf (cfg.context != null) {
      "${cfg.path}/AGENTS.md".source = cfg.context;
      "${cfg.path}/CLAUDE.md".text = "@AGENTS.md\n";
    };
  };
}
