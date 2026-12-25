{
  programs = {
    direnv = {
      enable = true;
      # enableBashIntegration = true;
      # enableZshIntegration = true;
      nix-direnv.enable = true;

      silent = false;
    };

    direnv-instant.enable = true;

    # Pulumi repos use mise. Activated in the shell, since mise deprecated its direnv integration.
    mise.enable = true;
  };
}
