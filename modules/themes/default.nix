{
  config,
  lib,
  pkgs,
  ...
}:
{
  options.dotfiles.themes.radeon-neon = {
    palette = lib.mkOption {
      type = with lib.types; attrsOf (attrsOf (either str (listOf str)));
      description = "The Theme's Palette: groups of named `#rrggbb` colors or gradients (lists of colors).";
    };

    backdrop = lib.mkOption {
      type = lib.types.path;
      description = "SVG of the Theme's Backdrop.";
    };

    backdropPng = lib.mkOption {
      type = lib.types.package;
      readOnly = true;
      description = "The Backdrop rendered to PNG.";
      default = pkgs.runCommand "radeon-neon-backdrop.png" { nativeBuildInputs = [ pkgs.resvg ]; } ''
        resvg ${config.dotfiles.themes.radeon-neon.backdrop} $out
      '';
    };
  };
}
