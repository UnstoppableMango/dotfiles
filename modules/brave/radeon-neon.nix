{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.dotfiles.themes.radeon-neon;
  inherit (cfg.palette) gray roles;

  rgb =
    hex:
    map (i: lib.fromHexString (lib.substring i 2 hex)) [
      1
      3
      5
    ];

  themeManifest = pkgs.writers.writeJSON "manifest.json" {
    manifest_version = 3;
    name = "radeon-neon";
    version = "1.0";
    theme.colors = lib.mapAttrs (_: rgb) {
      frame = gray.surface-0;
      frame_inactive = gray.surface-0;
      background_tab = gray.surface-1;
      background_tab_inactive = gray.surface-1;
      toolbar = gray.surface-2;
      tab_text = gray.text-primary;
      tab_background_text = gray.text-secondary;
      tab_background_text_inactive = gray.text-muted;
      bookmark_text = gray.text-primary;
      toolbar_text = gray.text-primary;
      toolbar_button_icon = roles.accent;
      omnibox_background = gray.surface-0;
      omnibox_text = gray.text-primary;
    };
  };

  newTabManifest = pkgs.writers.writeJSON "manifest.json" {
    manifest_version = 3;
    name = "radeon-neon new tab";
    version = "1.0";
    chrome_url_overrides.newtab = "newtab.html";
  };

  newTabPage = pkgs.writeText "newtab.html" ''
    <!doctype html>
    <title>New Tab</title>
    <style>
      html { height: 100%; background: ${gray.surface-0} url(backdrop.png) center / cover; }
    </style>
  '';

  backdrop = pkgs.runCommand "radeon-neon-backdrop.png" { nativeBuildInputs = [ pkgs.resvg ]; } ''
    resvg ${cfg.backdrop} $out
  '';

  extensions = pkgs.linkFarm "radeon-neon-brave" {
    "theme/manifest.json" = themeManifest;
    "new-tab/manifest.json" = newTabManifest;
    "new-tab/newtab.html" = newTabPage;
    "new-tab/backdrop.png" = backdrop;
  };
in
{
  options.dotfiles.brave.themes.radeon-neon.enable =
    lib.mkEnableOption "the radeon-neon Theme in Brave";

  config = lib.mkIf config.dotfiles.brave.themes.radeon-neon.enable {
    programs.brave.commandLineArgs = [
      "--load-extension=${extensions}/theme,${extensions}/new-tab"
    ];
  };
}
