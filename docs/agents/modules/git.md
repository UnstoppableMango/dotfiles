# git

## Signing

`git/signing.nix` signs commits (not tags) with `dotfiles.git.signing.key`, an SSH public key by default, which each host sets.
The private half is whatever the host's `dotfiles.ssh.agent` holds.
For the SSH format the key reaches git through `gpg.ssh.defaultKeyCommand`, not `user.signingKey`: the first agent key that is `signing.key` or one of `allowedSigners` signs, and `signing.key` when the agent holds none.
A key forwarded into an SSH session (`home/ssh.nix` forwards to hades) therefore signs there, with no passphrase prompt on the remote desktop.

`dotfiles.git.signing.allowedSigners` comes from `home/git.nix`, every machine's key, and becomes `gpg.ssh.allowedSignersFile`, so a commit signed on one machine verifies on the others.
A bare key verifies as `user.email`; an `{ email, key }` entry is for a key that signs under another email.
An entry also takes `validAfter` and `validBefore` (ssh-keygen's `valid-after`/`valid-before`), which bound the window a key's signatures verify in.

Git checks a signature against the time it was created, so retire a key by moving it out of the host's `signing.key` and into this list with a `validBefore`.
Dropping a key outright unverifies its whole history.

## Local config

`dotfiles.git.localConfig` (`~/.config/git/config.local` by default) is an `include` rendered after every generated section, so a later directive there overrides anything above it.
It holds anything whose existence is not public (a work account's conditional include, a client's credential helper).
Git ignores the include when the file is absent, so nothing creates it.

## opencommit

`git/opencommit.nix` renders the whole of `~/.opencommit` through `sops.templates` when `dotfiles.git.openCommit.apiKeySecret` names a `sops.secrets` entry, because opencommit skips its defaults once that file exists.
The file route rather than `OCO_API_KEY`, since the `prepare-commit-msg` hook also fires for editor and GUI commits that never see a login shell.

- The hook reaches repos through `init.templateDir` rather than a global `core.hooksPath`, because lefthook and similar tools install their hooks into whatever `core.hooksPath` names, which for a global value means every repo.
- The template is a store directory of regular files, since git copies a template symlink as a symlink.
  Its hook execs `~/.config/git/opencommit-hook`, so a copied hook holds no store path and follows the current generation.
- Only repos created after the switch get it; `git init` inside an existing repo adds it without touching hooks already there.
- `dotfiles.git.openCommit.models` seeds `~/.opencommit-models.json` when it is absent or empty, because only `oco models --refresh` writes that file and the package's MODEL_LIST lags the provider API by months.
  It is a discovery aid: opencommit validates `OCO_MODEL` as a string and nothing more.
- `dotfiles.git.openCommit.typeEmoji` has the hook insert an emoji after the Conventional Commit prefix (`feat(git): ✨ ...`).
  `OCO_EMOJI` replaces the conventional-commit prompt with a GitMoji one that drops the type, so an assertion rejects the two together.
- With OpenRouter on, `OCO_TOKENS_MAX_INPUT` is 128000.
  Below that limit oco drafts one message for the whole diff; above it, it drafts one per file chunk and joins them, which puts several title lines in one commit.

## OAuth

`git/oauth.nix` adds git-credential-oauth for each URL in `dotfiles.git.oauth.hosts`.
The helper is set per URL, not globally, because a global oauth helper also starts a browser login for github.com, gitlab.com, and other hosts it knows.
The `cache` helper comes before it, since git-credential-oauth only generates tokens and stores nothing.
A host named `gitea.*` or `forgejo.*` uses the client that Gitea and Forgejo preregister, so it needs no client ID.

## Gitea CLI

The module installs `gitea-cli` (`gt`), Gitea's official CLI, which replaced `tea` and needs Gitea 28 or newer.
`git/gitea.nix` writes gt's `hosts.yml` when `dotfiles.git.gitea.host` is set, and `GITEA_CLI_HOST` makes that instance the default.
The account signs each API request from the SSH agent (Gitea's HTTP signatures) with the key that signs commits, so no token exists to store or rotate, and one key both signs commits and signs in.
Gitea accepts a signature once that public key is an SSH key on the account; until then gt's requests are rejected as unauthenticated.
Verifying the key in Gitea's settings is what marks commits signed with it as verified, alongside the commit email being one of the account's.

- gt names its agent key by fingerprint in `hosts.yml`, so a `gt` wrapper writes one under `$XDG_RUNTIME_DIR/gitea-cli/<fingerprint>/` for the key `defaultKeyCommand` picks, and points `GITEA_CLI_CONFIG_DIR` at it.
  `config.yml` there links to `~/.config/gitea-cli/config.yml`, so preferences persist; `gt auth login` and `gt config set --host` do not.
- gt signs in as one key, so it cannot be git's credential helper; HTTPS pushes keep git-credential-oauth from `dotfiles.git.oauth.hosts`.
- `gitProtocol` defaults to `https`, which reaches the instance from anywhere.
- gt maps an SSH remote to the instance only when the remote names `sshHost`.
  For gitea.thecluster.io that is `gitea.thecluster.lan`, the host Gitea advertises in its SSH clone URLs, since public DNS carries only HTTPS.
  A remote written as `git@gitea.thecluster.io:`, which `hosts/common.nix` routes to the same server, still pushes but is not one gt recognizes.
