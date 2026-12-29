{
  description = "UnstoppableMango's dotfiles";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixpkgs-unstable";
    systems.url = "github:UnstoppableMango/nix-systems";

    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.systems.follows = "systems";
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      # nixpkgs deliberately not followed.
    };

    clan-core = {
      url = "https://git.clan.lol/clan/clan-core/archive/main.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.systems.follows = "systems";
      inputs.flake-parts.follows = "flake-parts";
      inputs.sops-nix.follows = "sops-nix";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hosts = {
      url = "github:UnstoppableMango/hosts";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    nixd = {
      url = "github:nix-community/nixd";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    nil = {
      url = "github:oxalica/nil";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim";
      # nixpkgs deliberately not followed.
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
    };

    nix-vscode-extensions = {
      url = "github:nix-community/nix-vscode-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    direnv-instant = {
      url = "github:Mic92/direnv-instant";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
    };

    nix-direnv = {
      url = "github:nix-community/nix-direnv";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    nix-init = {
      url = "github:nix-community/nix-init";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.nurl.inputs.nixpkgs.follows = "nixpkgs";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    gomod2nix = {
      url = "github:nix-community/gomod2nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-utils.follows = "flake-utils";
    };

    devctl = {
      url = "github:unmango/devctl";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.gomod2nix.follows = "gomod2nix";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    ux = {
      url = "github:unstoppablemango/ux";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.tdl.follows = "tdl";
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    zed = {
      url = "github:zed-industries/zed?ref=v0.217.3";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mangopkgs = {
      url = "github:unmango/pkgs";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
      inputs.gomod2nix.follows = "gomod2nix";
      inputs.nix2container.follows = "nix2container";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    nix2git = {
      url = "github:unmango/nix2git";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.home-manager.follows = "home-manager";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    mynix = {
      url = "github:UnstoppableMango/nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.gomod2nix.follows = "gomod2nix";
      inputs.treefmt-nix.follows = "treefmt-nix";
      inputs.systems.follows = "systems";
    };

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
    };

    tdl = {
      url = "github:UnstoppableMango/tdl";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.gomod2nix.follows = "gomod2nix";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
      inputs.home-manager.follows = "home-manager";
      inputs.mangopkgs.follows = "mangopkgs";
    };

    slip = {
      url = "github:unmango/slip";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
      inputs.mangopkgs.follows = "mangopkgs";
    };

    nix2container = {
      url = "github:nlewo/nix2container";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    # Private: only exports/links.json is read, for Zen's Cluster space.
    architecture = {
      url = "github:unmango/architecture";
      flake = false;
    };

    radeon-neon = {
      url = "git+https://gitea.thecluster.io/design/radeon-neon";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
    };

    design-browsers = {
      url = "git+https://gitea.thecluster.io/design/browsers";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
      # Only design/browsers' own check uses them.
      inputs.home-manager.follows = "";
      inputs.zen-browser.follows = "";
    };

    unmango-ai = {
      url = "git+https://gitea.thecluster.io/unmango/ai";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.flake-parts.follows = "flake-parts";
      inputs.systems.follows = "systems";
      inputs.treefmt-nix.follows = "treefmt-nix";
      inputs.ci.inputs.mangonix.follows = "mynix";
    };
  };

  outputs =
    inputs@{ flake-parts, self, ... }:
    let
      inherit (inputs.nixpkgs) lib;
      overlay = import ./overlay.nix { inherit inputs; };

      homeFor =
        system: host:
        inputs.home-manager.lib.homeManagerConfiguration {
          pkgs = inputs.nixpkgs.legacyPackages.${system};
          extraSpecialArgs = { inherit self; };
          modules =
            (with inputs; [
              stylix.homeModules.stylix
              nixvim.homeModules.nixvim
              sops-nix.homeManagerModules.sops
              direnv-instant.homeModules.direnv-instant
              self.homeModules.dotfiles
            ])
            ++ [
              (import ./hosts/common.nix {
                theme = {
                  inherit (inputs.radeon-neon.lib.themes.radeon-neon) palette;
                  inherit (inputs.radeon-neon.packages.${system}) backdrop;
                  corners = inputs.radeon-neon.lib.themes.radeon-neon.corners.sharp;
                };
                sshHosts = inputs.hosts.lib.addresses;
                clusterLinks = lib.importJSON "${inputs.architecture}/exports/links.json";
              })
            ]
            ++ lib.toList host;
        };

      # The hosts each user has a home on.
      homes = {
        erik = [
          "darter"
          "hades"
          "server"
          "theia"
        ];
        tz = [ "hades" ];
      };

      # `users/<user>/<host>.nix` holds what is true of that pair alone.
      homeOn =
        user: host:
        lib.nameValuePair "${user}@${host}" (
          homeFor "x86_64-linux" (
            [
              ./hosts/${host}.nix
              ./users/${user}
            ]
            ++ lib.optional (builtins.pathExists ./users/${user}/${host}.nix) ./users/${user}/${host}.nix
          )
        );
    in
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import inputs.systems;

      imports = with inputs; [
        systems.flakeModule or { }

        home-manager.flakeModules.home-manager
        treefmt-nix.flakeModule
        mynix.flakeModules.ci
      ];

      flake = {
        overlays.dotfiles = import ./overlay.nix { inherit inputs; };
        overlays.default = self.overlays.dotfiles;

        homeModules = {
          dotfiles.imports = with inputs; [
            design-browsers.homeModules.default
            nix2git.homeModules.nix2git
            tdl.homeModules.tdl
            unmango-ai.homeModules.default
            zen-browser.homeModules.default
            ./modules
          ];
        };

        nixvimModules.default.imports = [
          ./modules/neovim/nixvim-config.nix
          ./modules/neovim/nixvim-gossamer.nix
        ];

        homeConfigurations = lib.concatMapAttrs (user: lib.flip lib.genAttrs' (homeOn user)) homes // {
          "generic@x86_64-linux" = homeFor "x86_64-linux" ./hosts/generic-linux.nix;
          "generic@aarch64-darwin" = homeFor "aarch64-darwin" ./hosts/generic.nix;
          "generic@container" = homeFor "x86_64-linux" ./hosts/container.nix;
        };
      };

      perSystem =
        {
          inputs',
          lib,
          system,
          pkgs,
          ...
        }:
        {
          packages = {
            nixvim =
              (inputs.nixvim.lib.evalNixvim {
                inherit system;
                modules = [
                  { nixpkgs.overlays = [ overlay ]; }
                  self.nixvimModules.default
                ];
              }).config.build.package;
          }
          // lib.optionalAttrs (system == "x86_64-linux") {
            container = import ./container.nix {
              inherit pkgs;
              inherit (inputs'.nix2container.packages) nix2container;
              inherit (self.homeConfigurations."generic@container".config.home) username homeDirectory path;
              putterManifest = self.homeConfigurations."generic@container".config.home.internal.filePutterConfig;
            };
          };

          # Neither Hercules nor `nix flake check` builds homeConfigurations.
          checks = lib.optionalAttrs (system == "x86_64-linux") {
            home-erik-darter = self.homeConfigurations."erik@darter".activationPackage;
            home-generic-x86_64-linux = self.homeConfigurations."generic@x86_64-linux".activationPackage;
          };

          devShells.default = pkgs.mkShellNoCC {
            packages = with pkgs; [
              age
              bashInteractive
              direnv
              git
              gnumake
              home-manager
              inputs'.clan-core.packages.clan-cli
              (inputs'.mangopkgs.packages.graphify.withGrammars (ps: [ ps.tree-sitter-grammars.tree-sitter-nix ]))
              ldns
              nil
              nix
              nixd
              nixfmt
              shellcheck
              ssh-to-age
              sops
              watchexec
            ];
          };

          treefmt = {
            programs.nixfmt.enable = true;
            programs.prettier.enable = true;

            # sops rewrites these files in its own YAML layout on every edit,
            # so prettier re-indenting them turns each edit into two diffs.
            # graphify rewrites its output and its installed skill whole for the
            # same reason.
            settings.global.excludes = [
              "home/secrets/*"
              "graphify-out/*"
              ".claude/skills/graphify/*"
            ];
          };
        };
    };
}
