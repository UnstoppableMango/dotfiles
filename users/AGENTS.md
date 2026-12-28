# users/

One directory per user: what that user turns on, on every host and on each one.
`flake.nix` lists the hosts each user has a home on, and builds `<user>@<host>` from `hosts/common.nix`, `hosts/<host>.nix`, `users/<user>/default.nix` and, where it exists, `users/<user>/<host>.nix`, in that order.

## Rules

- `default.nix` holds what the user wants on every host they have a home on.
  A toggle they want on only some hosts goes in the pair file of each host that has it.
- `<host>.nix` holds what is true of that user on that host alone: a signing key, a kubeconfig, secrets encrypted to that host's key, the toggles and packages only that home has.
- Set nothing here that every account on a machine shares; that goes in `hosts/<host>.nix`.
- Set no value here that follows the identity to every host (a name, an email, a secret); erik's go in `home/`, and another identity's go in its own flake.
- Write literal toggles, for the reason in [hosts/](../hosts/AGENTS.md#rules).
- To give a user a home on another host, add the host to their list in `flake.nix`.
  A pair file is optional.

## Users

- `erik/default.nix`: `home/account.nix`, the username, and the floor every one of erik's homes has (git, gnupg, nix, sops, ssh, zsh with oh-my-zsh, containers, kubernetes, direnv, and the small CLI programs).
  It skips the rest of `home/`, because the personal layer declares sops secrets encrypted to the darter and hades keys only.
  `erik@server` and `erik@theia` have no pair file, so they are this floor plus their host file.
- `erik/darter.nix`: imports `home/`, and adds the dev toolchains and agent CLIs, obsidian, signal, stylix, zed, zen and T3 Code, its signing key, and the rosequartz KUBECONFIG.
- `erik/hades.nix`: imports `home/` and `home/vscode/hades.nix`, and adds the same toolchains plus the full desktop session (GNOME, with i3 and Hyprland beside it at the login screen), ocaml, dotnet, emacs, BizHawk, its signing key, the LAN-facing omnigent and remote-control toggles, the rosequartz admin identity that makes it own `~/.kube/config` outright, and its desktop package list.
- `tz/default.nix`: erik's work account.
  The nixos repo creates the account, makes zsh its shell, and installs the `home-manager` CLI, the 1Password app, and Tailscale for it.
  It carries the work toolchain (TypeScript with corepack for yarn, Python, VS Code, Claude Code and Crush, Chrome, Slack, Zoom, the AWS CLI) and 1Password as its SSH agent and signer, and nothing identifying: https://github.com/erasmussen-tz/dotfiles extends `tz@hades` with the git identity and signing key, AWS profiles, and `ai.router.apiKeyCommand`.
  tz has no sops; its secrets stay in 1Password.
  [`docs/tz.md`](../docs/tz.md) is the first-login runbook: the deploy, the switch, and the sign-ins no configuration can do.
