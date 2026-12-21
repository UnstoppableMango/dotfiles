{
  homeFor,
  lib,
  pkgs,
}:
let
  themed =
    browsers:
    (homeFor "x86_64-linux" {
      home = {
        username = "generic";
        homeDirectory = "/home/generic";
        stateVersion = "25.11";
      };
      dotfiles = lib.genAttrs browsers (_: {
        enable = true;
        themes.radeon-neon.enable = true;
      });
    }).config;

  home = themed [
    "brave"
    "zen"
  ];
  zenOnly = (themed [ "zen" ]).programs;

  flag = "--load-extension=";
  extensions = lib.splitString "," (
    lib.removePrefix flag (lib.findFirst (lib.hasPrefix flag) "" home.programs.brave.commandLineArgs)
  );
in
assert zenOnly.zen-browser.enable;
assert !zenOnly.brave.enable && zenOnly.brave.commandLineArgs == [ ];
pkgs.runCommand "radeon-neon-check"
  {
    nativeBuildInputs = [ pkgs.jq ];
    inherit extensions;
    zen = "${home.home-files}/.config/zen/default";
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

    grep -qi "$(jq -r .roles.accent <<< "$palette")" "$zen/chrome/userChrome.css"
    for surface in $(jq -r '.gray | with_entries(select(.key | startswith("surface-")))[]' <<< "$palette"); do
      grep -qi "$surface" "$zen/chrome/userChrome.css"
    done
    [ -s "$(grep -o '/nix/store/[^")]*backdrop.png' "$zen/chrome/userContent.css")" ]
    grep -q '"toolkit.legacyUserProfileCustomizations.stylesheets", true' "$zen/user.js"
    touch $out
  ''
