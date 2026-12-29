{
  overlays.default = final: prev: {
    # nixpkgs' wheel is named cmakelang, so the metadata check finds no cmake-format.
    # Drop this once nixpkgs-unstable has NixOS/nixpkgs#607566, which builds it from source.
    cmake-format = prev.cmake-format.overrideAttrs { dontCheckPythonMetadata = true; };
  };
}
