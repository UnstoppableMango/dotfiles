{ lib, ... }:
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
  };
}
