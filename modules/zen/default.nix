{ config, lib, ... }:
{
  imports = [ ./radeon-neon.nix ];

  options.dotfiles.zen.enable = lib.mkEnableOption "Zen Browser";
  config.programs.zen-browser.enable = config.dotfiles.zen.enable;
}
