# UnstoppableMango's dotfiles

[![CI](https://github.com/UnstoppableMango/dotfiles/actions/workflows/ci.yml/badge.svg)](https://github.com/UnstoppableMango/dotfiles/actions/workflows/ci.yml)
[![Last commit](https://img.shields.io/github/last-commit/UnstoppableMango/dotfiles)](https://github.com/UnstoppableMango/dotfiles/commits/main)
[![License: MIT](https://img.shields.io/github/license/UnstoppableMango/dotfiles)](LICENSE)
[![Nix flake](https://img.shields.io/badge/nix-flake-blue?logo=nixos)](flake.nix)
[![Hercules CI](https://hercules-ci.com/api/v1/site/github/account/UnstoppableMango/project/dotfiles/badge)](https://hercules-ci.com/github/UnstoppableMango/dotfiles)

[Nix](https://nixos.org) has consumed my dotfiles.
`main` is not stable, my NixOS system configurations live over at [UnstoppableMango/nixos](https://github.com/UnstoppableMango/nixos).

This repo manages my [Home Manager](https://nix-community.github.io/home-manager/) config with [flake-parts](https://flake.parts/), using the "Dendritic Pattern": modules are grouped by category (browsers, editors, shells, ...) rather than by machine.

## Home configurations

| Configuration            | System         |
| ------------------------ | -------------- |
| `erik@darter`            | x86_64-linux   |
| `erik@hades`             | x86_64-linux   |
| `erik@server`            | x86_64-linux   |
| `tz@hades`               | x86_64-linux   |
| `generic@x86_64-linux`   | x86_64-linux   |
| `generic@aarch64-darwin` | aarch64-darwin |

No machine is named `server`; that entry exists so the headless host file is covered by `nix flake check`.
Neither is any machine or person named `generic`.
Those two build most of the modules with no identity attached, so the export below stays working for somebody who is not me instead of only breaking in their flake.

`erik@darter`, `erik@hades` and `tz@hades` are standalone Home Manager installs, switched with `make home`.
On hades, `make home` picks the configuration matching `$USER`.
Hades is also a NixOS machine, so its system half comes from the [nixos](https://github.com/UnstoppableMango/nixos) repo via `make system`; that repo takes only `overlays.default` and the dev shell from here.

## Layout

- `modules/` - option-driven software config, no identity
- `home/` - my identity and taste (including the account), consuming those options
- `users/` - one directory per user: which modules they turn on everywhere, plus what is true of them on one host
- `hosts/` - one file per machine: what every account on it shares; `common.nix` is what all configurations are built on

`modules/` is flat: one directory per piece of software, each with a `default.nix`, imported by existing rather than by being listed.

- `ai/` - Claude Code, GitHub Copilot CLI, Cursor CLI, and the per-service MCP toggles
- `brave/`, `zen/`, `obsidian/` - browsers and notes
- `vscode/`, `neovim/` (nixvim), `zed/`, `helix/`, `emacs/` - editors
- `kitty/`, `ghostty/` - terminals
- `zsh/` - Powerlevel10k plus oh-my-zsh (`dotfiles.zsh.ohMyZsh.enable`) or prezto (`dotfiles.zsh.prezto.enable`)
- `git/`, `gnupg/`, `onepassword/`, `sops/`, `ssh/` - identity and secret plumbing
- `c/`, `containers/`, `dotnet/`, `go/`, `javascript/`, `kubernetes/`, `nix/`, `ocaml/`, `python/`, `rust/` - language toolchains
- `gnome/`, `fonts/`, `stylix/`, `themes/` - desktop, fonts, theming
- `flake-update/`, `launch-services/` - automation, and macOS Launch Services registration

Every module is off until something sets its `dotfiles.<name>.enable`, so importing the modules turns nothing on.

## Consuming from another flake

The modules carry no identity, so another person can build a home configuration out of them.
Add this repo as an input, import `homeModules.dotfiles`, and turn on the modules you want:

```nix
{
  inputs.dotfiles.url = "github:UnstoppableMango/dotfiles";

  outputs =
    { nixpkgs, home-manager, dotfiles, ... }@inputs:
    {
      homeConfigurations."you@yourmachine" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.aarch64-darwin;
        modules = [
          # The editor modules reference `pkgs.gossamer` unless
          # `dotfiles.gossamer.enable = false`, so the overlay is not optional.
          {
            nixpkgs.overlays = [ dotfiles.overlays.default ];
            nixpkgs.config.allowUnfree = true;
          }

          # These four are what the `dotfiles.*` options build on.
          inputs.stylix.homeModules.stylix
          inputs.nixvim.homeModules.nixvim
          inputs.sops-nix.homeManagerModules.sops
          inputs.nix2git.homeModules.nix2git

          # Every `dotfiles.*` option, plus tdl's `programs.tdl.*`, `unmango.ai.*` and `ai.*`.
          dotfiles.homeModules.dotfiles

          {
            home.username = "you";
            home.homeDirectory = "/Users/you";
            home.stateVersion = "25.05";

            dotfiles = {
              git.enable = true;
              zsh.enable = true;
              zsh.ohMyZsh.enable = true;
              neovim.enable = true;
            };
          }
        ];
      };
    };
}
```

Everything under `home/`, `users/` and `hosts/` is my identity and my machines; it is not exported and not meant to be consumed.

Defaults that are mine rather than everyone's, and that you will probably want to override:

| Option                              | Default                                     |
| ----------------------------------- | ------------------------------------------- |
| `dotfiles.ssh.hosts`                | `{}`, fed `inputs.hosts.lib.addresses` here |
| `dotfiles.ssh.hostKeyAliasDomain`   | `thecluster.io`                             |
| `dotfiles.ssh.certAuthorities`      | the clan SSH CA public key                  |
| `dotfiles.kubernetes.rosequartz.*`  | my cluster's VIP, CA, and OIDC issuer       |
| `dotfiles.neovim.defaultConfig`     | `true`, the bundled nixvim config           |
| `dotfiles.zsh.p10kConfig`           | the bundled `.p10k.zsh`                     |
| `dotfiles.zed.extensions`           | the bundled extension list                  |
| `ai.workflow.checkoutRoot.context`  | the bundled `~/src` checkout-root doc       |
| `programs.kitty.settings`           | my fonts, layout, and background            |
| `programs.k9s.settings.k9s.ui.skin` | `pink`                                      |
| `programs.zed-editor.userSettings`  | Copilot on, telemetry metrics off           |

The omnigent OpenRouter provider turns on when `ai.router.apiKeySecret` names a `sops.secrets` entry, and stays off otherwise.

## Development

`make` targets save some typing:

```shell
$ make check   # nix flake check
$ make build   # home-manager build --flake $PWD
$ make fmt     # nix fmt (nixfmt + prettier via treefmt)
$ make watch   # rerun `nix flake check` on file changes
$ make update  # nix flake update
$ make home    # home-manager switch --flake $PWD
$ make system  # update + rebuild /etc/nixos (needs sudo)
```

Note: `make build` and `make home` both act on the local flake (`$PWD`), so a switch applies the working tree.
`homeup` is the same switch from any directory, installed by `modules/home-manager/` wherever `dotfiles.homeManager.enable` is set; `homeup -u` updates flake inputs first.

Overridable variables: `NIX`, `HOMEMANAGER`, `WATCHEXEC` (all have defaults).

[Hercules CI](https://hercules-ci.com/github/UnstoppableMango/dotfiles) builds the x86_64-linux checks and packages, which include the `erik@darter` and `generic@x86_64-linux` home configurations, using the `unstoppablemango` [Cachix](https://www.cachix.org/) cache.

## References and Links

- <https://github.com/brenno263/nix-config>
- <https://github.com/grey-lovelace/nixos-config>
- <https://github.com/BenMcH/dotfiles/tree/main/home-manager/dot-config/home-manager>
- <https://nixos-and-flakes.thiscute.world>
- <https://github.com/nmasur/dotfiles>
- <https://flake.parts/>
- <https://nix-community.github.io/home-manager/index.xhtml>
- <https://github.com/nocoolnametom/nix-config>
- <https://gitlab.com/Zaney/zaneyos>

### Dendritic Pattern

- <https://discourse.nixos.org/t/dendrix-dendritic-nix-configurations-distribution/65853>
- <https://github.com/vic/dendrix>
- <https://github.com/mightyiam/dendritic>
- <https://vic.github.io/dendrix/Dendritic.html>
- <https://github.com/mightyiam/infra/commit/b45e9e13759017fe18950ccc3b6deee2347e9175>
