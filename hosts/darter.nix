{
  # Pop!_OS, not NixOS.
  targets.genericLinux.enable = true;

  dotfiles = {
    # From Anthropic's apt repo: the FHS sandbox hides the host's /usr,
    # which breaks fontconfig and link opening on Pop!_OS.
    ai.claudeDesktop.enable = false;

    # A display, but no desktop session.
    fonts.enable = true;
  };

  programs = {
    # Pop!_OS ships this helper built but not on PATH.
    git.settings.credential.helper = "/usr/share/doc/git/contrib/credential/libsecret/git-credential-libsecret";

    # Not a clan machine, so the nixos repo's gc module never reaches this store.
    nh = {
      enable = true;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep-since 14d --keep 5";
      };
    };
  };
}
