{
  lib,
  pkgs,
  config,
  ...
}:
let
  inherit (config.home) homeDirectory;
in
{
  imports = [ ../../home ];

  unmango.ai.enable = true;

  dotfiles = {
    git.gitkraken.enable = true;
    git.signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKd+FX/6k9udgORS0uCLkvrKNaK5BXzsYYq1WaQ7+rOO erik@darter";
    homeManager.enable = true;
    slip.enable = true;
    yubikey.enable = true;
    yubikey.gui = true;

    c.enable = true;
    go.enable = true;
    gossamer.enable = false;
    javascript.enable = true;
    neovim.enable = true;
    python.enable = true;

    ai.omnigent.enable = false;

    obsidian.enable = true;
    signal.enable = true;
    stylix.enable = true;
    zed.enable = true;
    zen.enable = true;

    # OIDC context only, as a side file; the admin identity is hades'.
    kubernetes.rosequartz.enable = true;
  };

  programs = {
    tdl.enable = true;
  };

  # The app only: `dotfiles.ai.t3code` serves on every network this laptop joins.
  home.packages = [ pkgs.t3code ];

  # Writable file first, so `kubectl config use-context` has somewhere to write.
  home.sessionVariables.KUBECONFIG = lib.concatStringsSep ":" [
    "${homeDirectory}/.kube/config"
    "${homeDirectory}/${config.dotfiles.kubernetes.rosequartz.target}"
  ];
}
