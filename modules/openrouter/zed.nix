{
  lib,
  pkgs,
  config,
  ...
}:
let
  openrouter = config.unmango.ai.openrouter;
  inherit (config.dotfiles.openrouter) zed;
  pkg = pkgs.zed-editor;

  # Zed has no file route for the key, only its keychain or OPENROUTER_API_KEY.
  wrapped = pkgs.symlinkJoin {
    name = "zed-editor-openrouter-${pkg.version}";
    paths = [ pkg ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/${pkg.meta.mainProgram} \
        --run 'export OPENROUTER_API_KEY="$(cat ${openrouter.apiKeyFile})"'
    '';
    inherit (pkg) meta;
    # programs.zed-editor.installRemoteServer reads both off the package.
    passthru = pkg.passthru // {
      inherit (pkg) remote_server remoteServerExecutableName;
    };
  };
in
{
  options.dotfiles.openrouter.zed = {
    enable = lib.mkOption {
      type = lib.types.bool;
      # It reads the key from a file, which `apiKeyCommand` alone does not give.
      default = openrouter.apiKeySecret != null;
      defaultText = lib.literalExpression "config.unmango.ai.openrouter.apiKeySecret != null";
      description = ''
        OpenRouter as the Zed agent's model provider. The key reaches Zed
        through a wrapper around `zeditor`; on macOS, launching Zed.app from
        Finder or the Dock bypasses it.
      '';
    };

    model = lib.mkOption {
      type = lib.types.str;
      default = openrouter.models.default;
      defaultText = lib.literalExpression "config.unmango.ai.openrouter.models.default";
      description = "OpenRouter model id the Zed agent defaults to.";
    };
  };

  config = lib.mkIf (openrouter.enable && zed.enable && config.dotfiles.zed.enable) {
    programs.zed-editor = {
      package = lib.mkDefault wrapped;
      userSettings = {
        language_models.open_router.api_url = openrouter.baseUrl;
        agent.default_model = {
          provider = "openrouter";
          inherit (zed) model;
        };
      };
    };
  };
}
