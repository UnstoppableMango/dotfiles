{ lib, config, ... }:
{
  imports = [
    ./adhd.nix
    ./caveman.nix
    ./claude-desktop.nix
    ./coderabbit.nix
    ./comment-cleanup.nix
    ./gh-stack.nix
    ./mattpocock.nix
    ./moer.nix
    ./omnigent.nix
    ./ponytail.nix
    ./radeon-neon.nix
    ./t3code.nix
    ./tdd-orchestrator.nix
  ];

  # unmango/ai reads no dotfiles.* option, so these hand it what it used to.
  config.unmango.ai = {
    github.tokenFile = lib.mkIf (
      config.dotfiles.github.token.secret != null
    ) config.dotfiles.github.token.file;
    gossamer.enable = lib.mkDefault config.dotfiles.gossamer.enable;
  };
}
