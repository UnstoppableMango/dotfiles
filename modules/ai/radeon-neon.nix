{
  lib,
  config,
  ...
}:
let
  cfg = config.dotfiles.ai;
in
{
  options.dotfiles.ai.radeonNeon = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "radeon-neon: a cyberpunk Claude Code Desktop theme in AMD Radeon red, with a neon skyline backdrop, colors, message style and synth sound. The backdrop needs Desktop 2.1.324, the style and sound 2.1.329; older builds fall back to the colors alone.";
    };

    src = lib.mkOption {
      type = lib.types.path;
      description = "Checkout of https://gitea.thecluster.io/unmango/ai, which holds the plugin at plugins/radeon-neon.";
    };
  };

  config = lib.mkIf (cfg.enable && cfg.radeonNeon.enable) {
    programs.claude-code.plugins.radeon-neon = "${cfg.radeonNeon.src}/plugins/radeon-neon";
  };
}
