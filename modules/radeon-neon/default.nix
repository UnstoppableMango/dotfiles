{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.dotfiles.radeon-neon;

  backdropPng = pkgs.runCommand "radeon-neon-backdrop.png" { nativeBuildInputs = [ pkgs.resvg ]; } ''
    resvg ${cfg.backdrop} $out
  '';

  braveTarget = pkgs.callPackage ./brave.nix {
    inherit (cfg) palette;
    backdrop = backdropPng;
  };
in
{
  options.dotfiles.radeon-neon = {
    enable = lib.mkEnableOption "the radeon-neon Theme, on every enabled Target";

    palette = lib.mkOption {
      type = with lib.types; attrsOf (attrsOf (either str (listOf str)));
      description = "The Theme's Palette: groups of named `#rrggbb` colors or gradients (lists of colors).";
    };

    backdrop = lib.mkOption {
      type = lib.types.path;
      description = "SVG of the Theme's Backdrop.";
    };
  };

  config = lib.mkIf (cfg.enable && config.dotfiles.brave.enable) {
    programs.brave.commandLineArgs = [
      "--load-extension=${braveTarget}/theme,${braveTarget}/new-tab"
    ];
  };
}
