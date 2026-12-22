{ config, lib, ... }:
{
  config = lib.mkIf config.dotfiles.zen.enable {
    dotfiles.zen.extensions = {
      "{446900e4-71c2-419f-a6a7-df9c091e268b}" = "bitwarden-password-manager";
      "addon@darkreader.org" = "darkreader";
      "sponsorBlocker@ajay.app" = "sponsorblock";
      "{a4c4eda4-fb84-4a84-b4a1-f7c1cbf2a1ad}" = "refined-github-";
      "chrome-gnome-shell@gnome.org" = "gnome-shell-integration";
      "@react-devtools" = "react-devtools";
      "gitkraken-browser@gitkraken.com" = "gitkraken-browser-extension";
      "{3e4d2037-d300-4e95-859d-3cba866f46d3}" = "private-internet-access-ext";
      "{418ae587-206e-4cdd-aff4-1f2be9c46eeb}" = "grpc-web-developer-tools";
    };
  };
}
