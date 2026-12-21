{
  homeFor,
  lib,
  pkgs,
}:
let
  home =
    (homeFor "x86_64-linux" {
      home = {
        username = "generic";
        homeDirectory = "/home/generic";
        stateVersion = "25.11";
      };
      dotfiles.brave.enable = true;
      dotfiles.brave.themes.radeon-neon.enable = true;
    }).config;

  flag = "--load-extension=";
  extensions = lib.splitString "," (
    lib.removePrefix flag (lib.findFirst (lib.hasPrefix flag) "" home.programs.brave.commandLineArgs)
  );
in
pkgs.runCommand "radeon-neon-check"
  {
    nativeBuildInputs = [ pkgs.jq ];
    inherit extensions;
    palette = builtins.toJSON home.dotfiles.themes.radeon-neon.palette;
  }
  ''
    read -r theme newTab <<< "$extensions"

    color() {
      jq -r ".theme.colors.$1 | @sh" "$theme/manifest.json" | xargs printf '#%02x%02x%02x'
    }
    gray() {
      jq -r ".gray[\"$1\"]" <<< "$palette"
    }

    jq -e . "$theme/manifest.json" "$newTab/manifest.json" > /dev/null
    [ "$(color frame)" = "$(gray surface-0)" ]
    [ "$(color toolbar)" = "$(gray surface-2)" ]
    [ -s "$newTab/backdrop.png" ]
    grep -q backdrop.png "$newTab/$(jq -r .chrome_url_overrides.newtab "$newTab/manifest.json")"
    touch $out
  ''
