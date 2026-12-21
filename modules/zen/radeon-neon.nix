{ config, lib, ... }:
let
  cfg = config.dotfiles.themes.radeon-neon;
  inherit (cfg.palette) gray roles ui;
  backdrop = "${gray.surface-0} url(\"file://${cfg.backdropPng}\") center / cover";
in
{
  options.dotfiles.zen.themes.radeon-neon.enable = lib.mkEnableOption "the radeon-neon Theme in Zen";

  config = lib.mkIf config.dotfiles.zen.themes.radeon-neon.enable {
    programs.zen-browser.profiles.default = {
      # Zen's remaining colors are light-dark() pairs; 0 is dark.
      settings."zen.view.window.scheme" = 0;

      # Zen redeclares some of these on the elements after :root.
      userChrome = ''
        :root:not([zen-private-window="true"]) {
          &, zen-workspace, .zen-browser-generic-background, .urlbar-background, .toolbarbutton-1 {
            --zen-primary-color: ${roles.accent} !important;
            --zen-colors-primary: ${gray.surface-3} !important;
            --zen-colors-secondary: ${gray.surface-2} !important;
            --zen-colors-tertiary: ${gray.surface-1} !important;
            --zen-colors-input-bg: ${gray.surface-2} !important;
            --zen-colors-border: ${ui.tool-border} !important;
            --zen-colors-primary-foreground: ${gray.text-primary} !important;
            --zen-main-browser-background: ${gray.surface-0} !important;
            --zen-main-browser-background-old: ${gray.surface-0} !important;
            --zen-main-browser-background-toolbar: ${gray.surface-0} !important;
            --zen-main-browser-background-toolbar-old: ${gray.surface-0} !important;
            --zen-themed-toolbar-bg-transparent: ${gray.surface-0} !important;
            --zen-urlbar-background-base: ${gray.surface-1} !important;
            --zen-urlbar-background-transparent: ${gray.surface-1} !important;
            --toolbox-textcolor: ${gray.text-primary} !important;
            --toolbarbutton-icon-fill: ${roles.accent} !important;
            --tab-background-color-selected: ${gray.surface-3} !important;
            --arrowpanel-background: ${gray.surface-1} !important;
            --arrowpanel-color: ${gray.text-primary} !important;
            --arrowpanel-border-color: ${ui.tool-border} !important;
          }
        }

        /* The blank page Zen shows when no tab is open. */
        :root[zen-has-empty-tab="true"] #tabbrowser-tabpanels .browserSidebarContainer.deck-selected {
          background: ${backdrop} !important;

          browser {
            opacity: 0 !important;
          }
        }
      '';

      userContent = ''
        @-moz-document url("about:newtab"), url("about:home") {
          body {
            background: ${backdrop} fixed !important;
          }
        }
      '';
    };
  };
}
