{ config, lib, ... }:
let
  cfg = config.dotfiles.zen;
in
{
  imports = [ ./radeon-neon.nix ];

  options.dotfiles.zen = {
    enable = lib.mkEnableOption "Zen Browser";

    extensions = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = { };
      example = {
        "addon@darkreader.org" = "darkreader";
      };
      description = ''
        Extensions Zen installs from addons.mozilla.org and keeps installed, as extension ID to the add-on's slug.
        The ID is the add-on's `browser_specific_settings.gecko.id`; Zen ignores an entry whose ID doesn't match the file it downloads.
      '';
    };
  };

  config.programs.zen-browser = lib.mkIf cfg.enable {
    enable = true;
    policies.ExtensionSettings = lib.mapAttrs (_: slug: {
      install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
      installation_mode = "force_installed";
    }) cfg.extensions;
  };
}
