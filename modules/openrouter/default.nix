# OpenRouter itself, and its Crush and opencode integrations, are
# `unmango.ai.openrouter` in unmango/ai. These are the integrations for tools
# that dotfiles owns.
{
  imports = [
    ./omnigent.nix
    ./opencommit.nix
    ./zed.nix
  ];
}
