{ lib, config, ... }:
{
  imports = [
    ./claude-desktop.nix
    ./coderabbit.nix
    ./gh-stack.nix
    ./omnigent.nix
    ./radeon-neon.nix
    ./t3code.nix
  ];

  # ai/mcp reads no dotfiles.* option, so these hand it what it used to.
  config.ai.mcp = {
    github.tokenFile = lib.mkIf (
      config.dotfiles.github.token.secret != null
    ) config.dotfiles.github.token.file;
    gossamer.enable = lib.mkDefault config.dotfiles.gossamer.enable;
  };
}
