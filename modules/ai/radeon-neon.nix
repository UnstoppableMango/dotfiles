{
  pkgs,
  lib,
  config,
  ...
}:
let
  cfg = config.dotfiles.ai;

  defaultSrc = pkgs.fetchgit {
    url = "https://gitea.thecluster.io/unmango/ai";
    rev = "881357b4b823b3be862c4b032d0012b23bb22df3";
    hash = "sha256-o3Aorn4oQRYML945IdnvaNlq/ZrVv0deL5WvmbioZvU=";
  };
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
      default = defaultSrc;
      defaultText = lib.literalExpression "pkgs.fetchgit { url = \"https://gitea.thecluster.io/unmango/ai\"; ... }";
      description = "Checkout of https://gitea.thecluster.io/unmango/ai, which holds the plugin at plugins/radeon-neon.";
    };
  };

  config = lib.mkIf (config.unmango.ai.enable && cfg.radeonNeon.enable) {
    # Not programs.claude-code.plugins: it links each entry separately, so the
    # hooks module resolves outside the plugin folder and the loader refuses it.
    home.file."${config.programs.claude-code.configDir}/skills/radeon-neon".source =
      "${cfg.radeonNeon.src}/plugins/radeon-neon";
  };
}
