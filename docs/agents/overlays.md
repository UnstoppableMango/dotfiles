# Overlays and packaging

`overlay.nix` composes the overlays from inputs (devctl, mangopkgs, nil, nix-direnv, nix-vscode-extensions, tdl) with the local ones from `overlays/`, and `hosts/common.nix` applies the result.

- `tdl.overlays.default` composes gomod2nix's overlay in (tdl is built with its `buildGoApplication`), so `buildGoApplication` and `mkGoEnv` land in `pkgs` alongside `tdl` and `vscode-tdl`.
- `overlays/clan.nix` and `overlays/slip.nix` lift a package out of an input that exports no overlay (`clan-core` and `slip`).
- Software with no nixpkgs package and no upstream flake is packaged in https://github.com/unmango/pkgs and arrives through the `mangopkgs` overlay.

## Dev shell

The dev shell (`direnv allow` or `nix develop`) carries the tools `make` calls.
Its graphify is `inputs'.mangopkgs.packages.graphify.withGrammars` with nixpkgs' `tree-sitter-nix`: graphify reads `.nix` files only through a patch in https://github.com/unmango/pkgs, and only when that grammar is installed.
