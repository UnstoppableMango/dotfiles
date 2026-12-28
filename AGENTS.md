# AGENTS.md

A Nix flake (flake-parts plus Home Manager) that manages one user's home environment, `erik`, across several Linux hosts.
The NixOS system configs live in https://github.com/UnstoppableMango/nixos; nothing here configures a system.

## Commands

All tasks go through `make`:

```sh
make check   # nix flake check
make build   # build the home configuration from the local flake
make fmt     # nix fmt (treefmt)
make home    # switch home-manager from this checkout
make graph   # rebuild graphify-out/ after changing .nix files
```

`make check` builds only the `erik@darter` and `generic@x86_64-linux` home configurations (exposed as checks), so validate a module change with `make build`.
`make build` picks the configuration from `hostname -s` (darter, hades and theia build their own, macOS builds `generic@aarch64-darwin`, any other Linux box builds `erik@server`).
Set `HOME_CONFIG` to build another, for example `make build HOME_CONFIG=erik@hades`.

## Architecture

Four top-level directories, in dependency order.
Each has an `AGENTS.md` with the rules for files in it; read it before adding or moving a file there.

- [`modules/`](modules/AGENTS.md): generic, option-driven software configuration with no identity baked in.
  Declares `dotfiles.*` options; sets no personal values.
- [`home/`](home/AGENTS.md): erik's identity (the account, git email, GNOME dconf, secrets).
  Consumes `dotfiles.*`; declares none.
- [`users/`](users/AGENTS.md): one directory per user: what they turn on everywhere, and what is true of them on one host.
- [`hosts/`](hosts/AGENTS.md): one file per machine, with what every account on it shares, plus `common.nix`, which every configuration is built on.

A user and a host combine many-to-many: `flake.nix` lists the hosts each user has a home on and builds `<user>@<host>` from the two.

The reasoning behind the split is in [docs/agents/architecture.md](docs/agents/architecture.md).

Only `flake.nix` and `overlay.nix` use `inputs`.
Every other file takes the values it needs as arguments or options, which `flake.nix` reads out of the inputs, so no other file depends on the shape of an input.

## graphify

When `graphify-out/graph.json` exists, run `graphify query "<question>"` before your first grep, search, or source-file read about this repository, and put this rule in every subagent prompt that explores code.
See [docs/agents/graphify.md](docs/agents/graphify.md) for the other commands and how the graph is built.

## Topic docs

- [Architecture: class vs instance, nixpkgs ownership, flake layout](docs/agents/architecture.md)
- [Overlays and packaging](docs/agents/overlays.md)
- [CI and Cachix](docs/agents/ci.md)
- [The container image (`generic@container`)](docs/agents/container.md)
- Module notes: [ai and openrouter](docs/agents/modules/ai.md), [git](docs/agents/modules/git.md), [ssh, gpg, sops, yubikey, github token](docs/agents/modules/security.md), [desktop](docs/agents/modules/desktop.md), [toolchains](docs/agents/modules/toolchains.md), [shell, editors, and apps](docs/agents/modules/apps.md)
- Runbooks: [github-token](docs/github-token.md), [yubikey](docs/yubikey.md), [i3](docs/i3.md), [hyprland](docs/hyprland.md)

## Agent skills

### VCS

git, remote `origin`, default branch `main`.
See `docs/agents/vcs.md`.

### Forge

GitHub at `github.com/UnstoppableMango/dotfiles`, through the `gh` CLI.
See `docs/agents/forge.md`.

### Issue tracker

Issues are tracked in this repo's GitHub issues at `github.com/UnstoppableMango/dotfiles`, through the `gh` CLI.
See `docs/agents/issue-tracker.md`.

### Triage labels

The five default triage labels, each named after its role: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`.
See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `CONTEXT.md` and `docs/adr/` at the repo root.
See `docs/agents/domain.md`.
