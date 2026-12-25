{
  # Not all of `home/`: its sops secrets are encrypted to the darter and
  # hades keys only, so those two homes import the rest.
  imports = [ ../../home/account.nix ];

  home.username = "erik";

  dotfiles = {
    git.enable = true;
    gnupg.enable = true;
    nix.enable = true;
    sops.enable = true;
    ssh.enable = true;
    zsh.enable = true;
    zsh.ohMyZsh.enable = true;

    containers.enable = true;
    kubernetes.enable = true;
  };

  programs = {
    home-manager.enable = true;

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    fzf.enable = true;
    grep.enable = true;
    htop.enable = true;
    jq.enable = true;
    less.enable = true;
    ripgrep.enable = true;
    vim.enable = true;
  };
}
