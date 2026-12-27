{
  config,
  lib,
  pkgs,
  ...
}:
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

    spaces = lib.mkOption {
      type = lib.types.attrsOf (
        lib.types.attrsOf (
          lib.types.submodule {
            options = {
              title = lib.mkOption { type = lib.types.str; };
              url = lib.mkOption { type = lib.types.str; };
            };
          }
        )
      );
      default = { };
      example = {
        Cluster."gitea.example.com" = {
          title = "Gitea";
          url = "https://gitea.example.com";
        };
      };
      description = ''
        Spaces Zen declares in the default profile, each a set of pins ordered by title.
        Zen identifies a pin by its attribute name, so renaming one replaces it.
        Home Manager applies them only while Zen is closed, and leaves pins added by hand alone.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    programs.zen-browser = {
      enable = true;
      policies.ExtensionSettings = lib.mapAttrs (_: slug: {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
        installation_mode = "force_installed";
      }) cfg.extensions;

      profiles.default.spaces = lib.mapAttrs (_: pins: {
        pins = lib.listToAttrs (
          lib.imap0 (position: name: {
            inherit name;
            value = {
              inherit position;
              inherit (pins.${name}) title url;
            };
          }) (lib.sortOn (name: pins.${name}.title) (lib.attrNames pins))
        );
      }) cfg.spaces;
    };

    # GLib skips a desktop entry whose bare Exec isn't on PATH, as in Claude Desktop's sandbox.
    xdg.dataFile."applications/zen-beta.desktop".source =
      let
        zen = config.programs.zen-browser.finalPackage;
      in
      pkgs.runCommand "zen-beta.desktop" { } ''
        substitute ${zen}/share/applications/zen-beta.desktop $out \
          --replace-fail "Exec=zen-beta" "Exec=${zen}/bin/zen-beta"
      '';
  };
}
