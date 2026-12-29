# hosts/

One file per machine: what is true of it for every account on it.
`flake.nix` pairs `common.nix` and a host file with a user from [`users/`](../users/AGENTS.md), so every configuration gets the whole option set.

## Rules

- A host file holds machine facts: the platform (`targets.genericLinux`), whether it has a display, workarounds for its distribution, a package only it installs.
  What one user turns on there goes in `users/<user>/<host>.nix`.
- Set no personal values here; they go in `home/`.
- The `generic*` configurations and `container.nix` pair with no user.
  They exist for build coverage, set their own throwaway account, and may layer: `generic-linux.nix` imports `generic.nix`.
- A toggle cannot read the platform from `pkgs`.
  `pkgs` depends on `nixpkgs.overlays`, stylix's overlay reads `config.lib`, and merging `config.lib` forces every module's conditional `lib` definition (Home Manager's rofi under `dotfiles.i3.enable`, for one), so `i3.enable = isLinux` is an infinite recursion.
  Write literal toggles.

## common.nix

- Imports `homeModules.dotfiles` and the stylix, nixvim, and sops-nix modules, once.
- Owns `nixpkgs.overlays`, `nixpkgs.config`, and `nix.package` (see [architecture](../docs/agents/architecture.md#nixpkgs-ownership)).
- Adds the `unstoppablemango` Cachix substituter (see [CI and Cachix](../docs/agents/ci.md)).
- Feeds flake-input data to module options from the arguments `flake.nix` passes it, since it never sees `inputs`: `sshHosts` (the `hosts` input's addresses) to `dotfiles.ssh.hosts`, `theme` (design/radeon-neon's Palette, Backdrop and corner radius) to `design.theme` and the Claude Mod, and `clusterLinks` (`architecture`'s `exports/links.json`) to Zen's Cluster space.

## Configurations

| Configuration            | Host file           | User                                                         |
| ------------------------ | ------------------- | ------------------------------------------------------------ |
| `erik@darter`            | `darter.nix`        | `users/erik/` with `erik/darter.nix`                         |
| `erik@hades`             | `hades.nix`         | `users/erik/` with `erik/hades.nix`                          |
| `erik@server`            | `server.nix`        | `users/erik/`                                                |
| `erik@theia`             | `theia.nix`         | `users/erik/`                                                |
| `tz@hades`               | `hades.nix`         | `users/tz/`                                                  |
| `generic@container`      | `container.nix`     | None; see [container](../docs/agents/container.md)           |
| `generic@x86_64-linux`   | `generic-linux.nix` | None                                                         |
| `generic@aarch64-darwin` | `generic.nix`       | None; the only consumer of the darwin branches in `modules/` |

- `darter.nix`: a Pop!_OS laptop, not NixOS, so it sets `targets.genericLinux`, leaves Claude Desktop to apt, points git at the system's libsecret helper, and cleans its own store with `nh`.
  It has a display without a desktop session, so it turns on fonts.
  Only `make home` applies there.
- `hades.nix`: a NixOS desktop; it turns on fonts.
  The desktop session is in `users/erik/hades.nix`, since tz's home does not configure one.
  On hades `make system` rebuilds NixOS from the nixos repo, which configures the machine and the system accounts and nothing about a home environment.
- `server.nix`: no machine has this name; `make build` falls back to `erik@server` on other Linux boxes.
  It is headless, so it sets a curses pinentry and installs nano.
  It gets oh-my-zsh and Powerlevel10k from erik's floor; a headless host that wants no prompt sets `dotfiles.zsh.p10kConfig = null`.
- `theia.nix`: a NixOS rosequartz worker with a GNOME session on the iMac's screen: GNOME, Brave, ghostty, fonts, stylix and vlc.
  Its only home is erik's floor, so it holds no sops secrets and GNOME runs without erik's dconf preferences.
- `generic.nix`: turns most modules on, imports nothing from `home/`, and sets a throwaway account whose home directory follows the platform, so `homeModules.dotfiles` is built here rather than first breaking in someone else's flake.
