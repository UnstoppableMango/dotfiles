{
  pkgs,
  lib,
  config,
  ...
}:
let
  cfg = config.dotfiles.ai;

  # https://github.com/DietrichGebert/ponytail
  ponytail = pkgs.fetchFromGitHub {
    owner = "DietrichGebert";
    repo = "ponytail";
    tag = "v5.3.3";
    hash = "sha256-CY0EifTY0UVc6/FPGVJjEfYEf/8QLsINQmoYYKZYh98=";
  };
in
{
  options.dotfiles.ai.ponytail = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "ponytail: steers agents to the shortest solution that works. The Claude Code plugin runs Node.js lifecycle hooks, so Node.js is installed with it; Copilot CLI and Crush get the skills alone.";
    };
  };

  config = lib.mkIf (cfg.enable && cfg.ponytail.enable) {
    programs.claude-code.plugins = { inherit ponytail; };

    programs.github-copilot-cli.skills.ponytail = "${ponytail}/skills/ponytail";
    dotfiles.ai.crush.crushrc = "option skill-path ${ponytail}/skills";

    home.packages = [ pkgs.nodejs ];
  };
}
