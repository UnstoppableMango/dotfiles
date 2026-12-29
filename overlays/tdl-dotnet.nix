{
  overlays.default = final: prev: {
    # The .NET 10.0.16 NativeAOT link passes -lz, which tdl-dotnet has no zlib for.
    # Drop this once tdl's nix/dotnet.nix adds zlib to buildInputs.
    tdl-dotnet = prev.tdl-dotnet.overrideAttrs (old: {
      buildInputs = old.buildInputs ++ [ final.zlib ];
    });
  };
}
