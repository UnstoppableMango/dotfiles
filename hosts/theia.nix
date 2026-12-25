{ pkgs, ... }:
{
  # A rosequartz worker with a GNOME session on its 5K display.
  home.packages = with pkgs; [
    fastfetch
    vlc
  ];

  dotfiles = {
    brave.enable = true;
    fonts.enable = true;
    ghostty.enable = true;
    gnome.enable = true;
    stylix.enable = true;
  };
}
