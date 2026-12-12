# ai and openrouter

## modules/ai/

This config is moving to https://gitea.thecluster.io/unmango/ai, one slice at a time; the `unmango-ai` input imports its `homeModules.default` (`unmango.ai.*`) into `homeModules.dotfiles`.

The agent setup (Claude Code, Copilot CLI, Crush, Cursor, OpenCode, Remote Control, the checkout root) and `global-context.md` live there under `unmango.ai.*`; their old `dotfiles.ai.*` names are aliases.
Each MCP integration and third-party service (aws, azure, cloudflare, figma, slack, gossamer, per-language servers) gets its own `.nix` toggle file.
`comment-cleanup/`, `moer/`, `nix-skill/`, and `tdd-orchestrator/` are skill submodules (a SKILL.md, plus agents for some).

- `omnigent.nix` installs omnigent and runs its server and host daemon; its model provider comes from `openrouter/omnigent.nix`.
- `t3code.nix` runs `t3 serve --lan` as a user service rather than `t3 service install`, which manages its own downloaded runtime.
  It listens on every interface and admits only paired devices; `t3 connect`, run once, adds T3 Connect's relay for access from outside the LAN.
  The tailnet on hades is the work account's, with shields up, so it is not a route for erik's phone.
- `github.nix` wraps `claude` and `copilot` to export `GITHUB_PERSONAL_ACCESS_TOKEN` from the decrypted token file at launch, since both the Claude `github` plugin and Copilot CLI expand that variable in the server's `Authorization` header.
  The remote-control unit runs the wrapped `claude` through `finalPackage`.
  It also adds the Claude `github` plugin, unless `ghAuth` swaps it for a `gh auth token` headersHelper.
- `mattpocock.nix` installs https://github.com/mattpocock/skills from `dotfiles.ai.mattpocock.src`.
  Copilot CLI's skill list is read from that checkout's `.claude-plugin/plugin.json`, the same list the Claude Code plugin loads.

### coderabbit.nix

Installs the CodeRabbit CLI from `mangopkgs` and turns its self-update off, since `coderabbit update` rewrites the binary in place and a nix-installed one lives in the read-only store.
Authentication is a rendered `~/.coderabbit/auth.json` (`{"type":"api_key",...}`), because the CLI reads no `CODERABBIT_API_KEY`.
Its api_key branch returns that file verbatim instead of consulting the OS credential store, so the file alone is a complete authenticated state.
The key comes from `dotfiles.ai.coderabbit.apiKeySecret`, and it has to be an agentic key; the CLI rejects a user API key.

## modules/openrouter/

OpenRouter is the one provider for every paid model outside Claude Code.
Claude Code stays on the Claude subscription, since Remote Control refuses an `ANTHROPIC_BASE_URL` other than api.anthropic.com.

`dotfiles.openrouter` turns on when `dotfiles.openrouter.apiKeySecret` names a `sops.secrets` entry, which only `home/` does.
An identity without sops sets `dotfiles.openrouter.apiKeyCommand` instead (an `op read`, say), which only Crush can use, since every other integration reads the key from a file.
`default.nix` holds the key and two model tiers (`models.default`, `models.fast`), and exposes read-only `baseUrl`, `apiKeyFile`, and `apiKeyPlaceholder`.
Each tool gets one file declaring `dotfiles.openrouter.<tool>.enable` (on by default) plus a model option defaulting to a tier, active only when OpenRouter and the tool are both enabled.
Adding a tool means adding a file and listing it in `default.nix`'s `imports`.

- `omnigent.nix`: `~/.omnigent/config.yaml` is runtime-owned (omnigent generates `host.host_id` there, and `omnigent config set --global` rewrites the whole file), so an activation script yq-assigns only `providers.openrouter` and leaves every sibling key alone.
  Its `auth_command` reads the key file, since the systemd user unit never sees a login shell.
- `crush.nix`: adds `provider add openrouter --api-key "$(cat ...)"` to the crushrc and fills the large and small model slots from the two tiers.
- `opencode.nix`: passes the key as `{file:...}`, which opencode resolves when it loads its config.
- `opencommit.nix`: sets `dotfiles.git.openCommit`'s key, provider, and model at `mkDefault`, and raises `OCO_TOKENS_MAX_INPUT` to 128000 (see [git](git.md#opencommit)).
- `zed.nix`: wraps `zeditor` to export `OPENROUTER_API_KEY` at launch, because Zed has no file route for the key.
  On macOS, launching Zed.app from Finder bypasses the wrapper.
