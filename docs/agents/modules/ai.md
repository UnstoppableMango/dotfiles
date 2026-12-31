# ai and openrouter

## modules/ai/

This config lives in https://gitea.thecluster.io/unmango/ai, a Distribution of Components from the Gitea `ai` org; the `unmango-ai` input imports its `homeModules.default` into `homeModules.dotfiles`.
Each Component declares `ai.<component>.*` (`ai.claude`, `ai.mcp`, `ai.router`, ...); set those, not the `unmango.ai.*` or `dotfiles.ai.*` aliases unmango/ai keeps for them, which warn.

The agent setup (Claude Code, Copilot CLI, Crush, Cursor, OpenCode) and `global-context.md` live there under `unmango.ai.*`, which `unmango.ai.enable` turns on; Remote Control is `ai.claude.remoteControl` and the checkout root `ai.workflow.checkoutRoot`.
So do the MCP integrations and language servers under `ai.mcp` (aws, azure, cloudflare, figma, slack, gossamer, the `github` server and its token wrapper); `default.nix` hands them `dotfiles.github.token` and `dotfiles.gossamer.enable`.
So do the Skills, the Vendored Skills (moer, tdd-orchestrator, off unless enabled) and the Sources (mattpocock, i-have-adhd, ponytail, caveman, hallmark), whose pins the Catalog (sudosubin/agents.nix, an input of ai/skills) picks; comment-cleanup is a Source too, from a gist that ai/skills pins, off unless enabled; dotfiles pins no Source.
So does OpenRouter (`ai.router`); see [modules/openrouter/](#modulesopenrouter).

- `omnigent.nix` installs omnigent and runs its server and host daemon; its model provider comes from `openrouter/omnigent.nix`.
- `t3code.nix` runs `t3 serve --lan` as a user service rather than `t3 service install`, which manages its own downloaded runtime.
  It listens on every interface and admits only paired devices; `t3 connect`, run once, adds T3 Connect's relay for access from outside the LAN.
  The tailnet on hades is the work account's, with shields up, so it is not a route for erik's phone.
  It owns `~/.local/share/applications/com.t3tools.T3Code.desktop`, named after the window's app id, because the app writes a hidden entry there on each start, which leaves GNOME showing a gear icon and no pin; the package's `t3code.desktop` is hidden so the app is listed once.

### coderabbit.nix

Installs the CodeRabbit CLI from `mangopkgs` and turns its self-update off, since `coderabbit update` rewrites the binary in place and a nix-installed one lives in the read-only store.
Authentication is a rendered `~/.coderabbit/auth.json` (`{"type":"api_key",...}`), because the CLI reads no `CODERABBIT_API_KEY`.
Its api_key branch returns that file verbatim instead of consulting the OS credential store, so the file alone is a complete authenticated state.
The key comes from `dotfiles.ai.coderabbit.apiKeySecret`, and it has to be an agentic key; the CLI rejects a user API key.

## modules/openrouter/

OpenRouter itself (the key, the model tiers) lives in ai/router under `ai.router`, and its Crush and opencode integrations in unmango/ai under `unmango.ai.openrouter`; that prefix and `dotfiles.openrouter` keep aliases of the `ai.router` leaves.
`home/` names the key's `sops.secrets` entry in `ai.router.apiKeySecret`.
What remains here are the integrations for tools dotfiles owns, each declaring `dotfiles.openrouter.<tool>.enable` (on by default) plus a model option defaulting to a tier, active only when OpenRouter and the tool are both enabled.

- `omnigent.nix`: `~/.omnigent/config.yaml` is runtime-owned (omnigent generates `host.host_id` there, and `omnigent config set --global` rewrites the whole file), so an activation script yq-assigns only `providers.openrouter` and leaves every sibling key alone.
  Its `auth_command` reads the key file, since the systemd user unit never sees a login shell.
- `opencommit.nix`: sets `dotfiles.git.openCommit`'s key, provider, and model at `mkDefault`, and raises `OCO_TOKENS_MAX_INPUT` to 128000 (see [git](git.md#opencommit)).
- `zed.nix`: wraps `zeditor` to export `OPENROUTER_API_KEY` at launch, because Zed has no file route for the key.
  On macOS, launching Zed.app from Finder bypasses the wrapper.

## modules/agent-src/

`dotfiles.agentSrc` is a checkout root for agents, `~/src/.agents` by default, with the same `<host>/<owner>/<repo>` layout as `~/src`.
It sits under `~/src` so agents there still read `~/src/AGENTS.md`, and hidden so `~/src/*/*` globs skip it.
Each entry of `repositories` becomes a nix2git repository with an HTTPS `origin`, and the bundled `AGENTS.md` tells agents to `git pull` a new one, since nix2git never clones.
hades points Remote Control's `rootDir` at it.
