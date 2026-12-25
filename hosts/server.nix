{ pkgs, ... }:
{
  home.packages = with pkgs; [
    nano
    fastfetch
  ];

  # No display to draw a prompt on.
  dotfiles.gnupg.pinentry = pkgs.pinentry-curses;
}
