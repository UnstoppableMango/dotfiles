{
  overlays.default = final: prev: {
    gk-cli = prev.gk-cli.overrideAttrs {
      # The check runs `timeout 3 gk setup`, which exceeds 3s on the CI runner.
      doInstallCheck = false;
    };
  };
}
