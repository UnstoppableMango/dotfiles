# Graph Report - dotfiles  (2026-12-13)

## Corpus Check
- 128 files · ~31,527 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 6 file(s) not represented in the graph (top: (none) 4, .lock 1, .zsh 1)

## Summary
- 576 nodes · 800 edges · 54 communities (37 shown, 17 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `64ee3319`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- openrouter/default.nix
- hades.settings.json
- image
- git/opencommit.nix
- palette
- ssh/default.nix
- rosequartz/default.nix
- palette
- hosts/hades.nix
- copilot-setup-steps
- ai/default.nix
- modules/containers/default.nix
- creation_rules
- json.schemaDownload.trustedDomains
- home/
- AGENTS.md
- AGENTS.md
- UnstoppableMango's dotfiles
- YubiKey onboarding
- GitHub MCP token
- Hyprland session
- i3 session
- extends
- [dockercompose]
- i3/default.nix
- slip/default.nix
- formatting
- hyprland/default.nix
- signal/default.nix
- Architecture
- [csharp]
- [github-actions-workflow]
- gopls
- [jsonc]
- [nix]
- vs-kubernetes
- yaml.schemas
- Shell, editors, and apps
- Desktop
- ssh, gnupg, onepassword, sops, yubikey, github token
- overlays.md
- The container image
- ai and openrouter
- git
- hosts/AGENTS.md
- Toolchains
- modules/

## God Nodes (most connected - your core abstractions)
1. `palette` - 17 edges
2. `palette` - 17 edges
3. `dotfiles.git.enable` - 15 edges
4. `dotfiles.zsh.enable` - 13 edges
5. `json.schemaDownload.trustedDomains` - 10 edges
6. `dotfiles.gossamer.enable` - 9 edges
7. `dotfiles.stylix.enable` - 9 edges
8. `dotfiles.zsh.ohMyZsh.enable` - 9 edges
9. `dotfiles.containers.enable` - 8 edges
10. `dotfiles.kubernetes.enable` - 8 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Import Cycles
- None detected.

## Communities (54 total, 17 thin omitted)

### Community 0 - "openrouter/default.nix"
Cohesion: 0.14
Nodes (21): dotfiles.openrouter.apiKeyCommand, dotfiles.openrouter.apiKeyFile, dotfiles.openrouter.apiKeyPlaceholder, dotfiles.openrouter.apiKeySecret, dotfiles.openrouter.baseUrl, dotfiles.openrouter.crush.enable, dotfiles.openrouter.crush.model, dotfiles.openrouter.crush.smallModel (+13 more)

### Community 1 - "hades.settings.json"
Cohesion: 0.05
Nodes (39): chat.fontSize, chat.mcp.gallery.enabled, debug.internalConsoleOptions, docker.lsp.telemetry, dotnet.defaultSolution, dotnetAcquisitionExtension.enableTelemetry, editor.experimental.treeSitterTelemetry, editor.formatOnSave (+31 more)

### Community 2 - "image"
Cohesion: 0.06
Nodes (37): NEEDS, TOKEN, if, needs, permissions, runs-on, steps, jobs (+29 more)

### Community 3 - "git/opencommit.nix"
Cohesion: 0.10
Nodes (17): renderValue, signerLine, dotfiles.git.localConfig, dotfiles.git.oauth.hosts, dotfiles.git.oauth.package, dotfiles.git.openCommit.apiKeySecret, dotfiles.git.openCommit.enable, dotfiles.git.openCommit.mode (+9 more)

### Community 4 - "palette"
Cohesion: 0.09
Nodes (21): author, name, palette, base00, base01, base02, base03, base04 (+13 more)

### Community 5 - "ssh/default.nix"
Cohesion: 0.18
Nodes (8): dotfiles.ai.radeonNeon.enable, dotfiles.ai.radeonNeon.src, dotfiles.onePassword.enable, dotfiles.ssh.certAuthorities, dotfiles.ssh.hostKeyAliasDomain, dotfiles.ssh.hosts, dotfiles.ssh.identityFiles, dotfiles.ssh.primaryIdentityFile

### Community 6 - "rosequartz/default.nix"
Cohesion: 0.12
Nodes (13): dotfiles.k9s.enable, dotfiles.kubernetes.rosequartz.admin.certFile, dotfiles.kubernetes.rosequartz.admin.keyFile, dotfiles.kubernetes.rosequartz.caFile, dotfiles.kubernetes.rosequartz.clusterName, dotfiles.kubernetes.rosequartz.currentContext, dotfiles.kubernetes.rosequartz.mode, dotfiles.kubernetes.rosequartz.oidc.clientId (+5 more)

### Community 7 - "palette"
Cohesion: 0.09
Nodes (21): author, name, palette, base00, base01, base02, base03, base04 (+13 more)

### Community 8 - "hosts/hades.nix"
Cohesion: 0.06
Nodes (51): outputs, isModule, downloadedAs, dotfiles.ai.claudeDesktop.enable, dotfiles.ai.coderabbit.enable, dotfiles.ai.omnigent.enable, dotfiles.bizhawk.enable, dotfiles.bizhawk.package (+43 more)

### Community 9 - "copilot-setup-steps"
Cohesion: 0.11
Nodes (17): permissions, runs-on, steps, jobs, copilot-setup-steps, name, on, pull_request (+9 more)

### Community 10 - "ai/default.nix"
Cohesion: 0.06
Nodes (27): dotfiles.ai.claudeDesktop.package, dotfiles.ai.coderabbit.apiKeySecret, dotfiles.ai.coderabbit.autoUpdate, dotfiles.ai.coderabbit.package, dotfiles.ai.coderabbit.region, dotfiles.ai.ghStack.enable, dotfiles.ai.omnigent.autostart, dotfiles.ai.omnigent.caBundle (+19 more)

### Community 11 - "modules/containers/default.nix"
Cohesion: 0.25
Nodes (6): dotfiles.containers.podmanAutostart, dotfiles.containers.podmanSocket, dotfiles.containers.registryCAs, dotfiles.containers.sharedAuth, dotfiles.containers.tui, dotfiles.containers.userRegistryConfig

### Community 12 - "creation_rules"
Cohesion: 0.33
Nodes (5): creation_rules, key_groups, path_regex, age, keys

### Community 13 - "json.schemaDownload.trustedDomains"
Cohesion: 0.20
Nodes (10): json.schemaDownload.trustedDomains, https://developer.microsoft.com/json-schemas/, https://docs.renovatebot.com/, https://json-schema.org/, https://json.schemastore.org/, https://raw.githubusercontent.com/devcontainers/spec/, https://raw.githubusercontent.com/googleapis/release-please/main/schemas/config.json, https://raw.githubusercontent.com/microsoft/vscode/ (+2 more)

### Community 14 - "home/"
Cohesion: 0.50
Nodes (4): Files, home/, Rules, Secrets

### Community 20 - "AGENTS.md"
Cohesion: 0.40
Nodes (4): Architecture, Commands, graphify, Topic docs

### Community 32 - "UnstoppableMango's dotfiles"
Cohesion: 0.25
Nodes (7): Consuming from another flake, Dendritic Pattern, Development, Home configurations, Layout, References and Links, UnstoppableMango's dotfiles

### Community 33 - "YubiKey onboarding"
Cohesion: 0.29
Nodes (6): New key, New machine, Prerequisites, Recovery, Troubleshooting, YubiKey onboarding

### Community 36 - "GitHub MCP token"
Cohesion: 0.40
Nodes (4): Expiry check, GitHub MCP token, Rotating, Token settings

### Community 37 - "Hyprland session"
Cohesion: 0.40
Nodes (4): Hyprland session, NixOS (hades), Switching, What the session is

### Community 38 - "i3 session"
Cohesion: 0.40
Nodes (4): i3 session, NixOS (hades), Other distributions (darter), Switching

### Community 39 - "extends"
Cohesion: 0.40
Nodes (4): extends, $schema, github>UnstoppableMango/renovate-config, github>UnstoppableMango/renovate-config:nix

### Community 40 - "[dockercompose]"
Cohesion: 0.40
Nodes (5): [dockercompose], editor.autoIndent, editor.defaultFormatter, editor.insertSpaces, editor.tabSize

### Community 42 - "i3/default.nix"
Cohesion: 0.06
Nodes (18): exec, line, dotfiles.emacs.enable, dotfiles.gnome.enable, dotfiles.gossamer.enable, dotfiles.i3.applets, dotfiles.i3.autostart, dotfiles.i3.familiarKeys (+10 more)

### Community 43 - "slip/default.nix"
Cohesion: 0.40
Nodes (4): dotfiles.slip.notebook.init, dotfiles.slip.notebook.path, dotfiles.slip.package, dotfiles.slip.zk.settings

### Community 44 - "formatting"
Cohesion: 0.50
Nodes (4): command, formatting, nix.serverSettings, nil

### Community 54 - "hyprland/default.nix"
Cohesion: 0.20
Nodes (9): bind, exec, dpms, dotfiles.hyprland.enable, dotfiles.hyprland.fileManager, dotfiles.hyprland.lock.enable, dotfiles.hyprland.menu, dotfiles.hyprland.terminal (+1 more)

### Community 62 - "Architecture"
Cohesion: 0.29
Nodes (7): Architecture, Class vs instance, Flake layout, nixpkgs ownership, No category layer, No shared-identity layer, Switching and updates

### Community 78 - "Shell, editors, and apps"
Cohesion: 0.33
Nodes (6): Apps, Editors, home-manager/, Shell, editors, and apps, slip/, zsh/

### Community 79 - "Desktop"
Cohesion: 0.33
Nodes (6): Desktop, gnome/, hyprland/, i3/, launch-services/, stylix/, fonts/, terminals

### Community 80 - "ssh, gnupg, onepassword, sops, yubikey, github token"
Cohesion: 0.29
Nodes (7): github token, gnupg, onepassword, sops, ssh, ssh, gnupg, onepassword, sops, yubikey, github token, yubikey

### Community 82 - "The container image"
Cohesion: 0.40
Nodes (5): Home files at start, Left off, Non-interactive defaults, The container image, Userland and toolchains

### Community 83 - "ai and openrouter"
Cohesion: 0.50
Nodes (4): ai and openrouter, coderabbit.nix, modules/ai/, modules/openrouter/

### Community 84 - "git"
Cohesion: 0.33
Nodes (6): git, Gitea CLI, Local config, OAuth, opencommit, Signing

### Community 85 - "hosts/AGENTS.md"
Cohesion: 0.13
Nodes (11): Cachix, CI, CI and Cachix, Check, Deploy, Sign in, tz: first login on hades, common.nix (+3 more)

### Community 86 - "Toolchains"
Cohesion: 0.50
Nodes (4): containers/, kubernetes/, tdl, Toolchains

### Community 88 - "modules/"
Cohesion: 0.50
Nodes (4): Drift signals, Module notes, modules/, Rules

## Knowledge Gaps
- **84 isolated node(s):** `github>UnstoppableMango/renovate-config`, `github>UnstoppableMango/renovate-config:nix`, `dotfiles.ai.claudeDesktop.package`, `dotfiles.ai.coderabbit.package`, `dotfiles.ai.coderabbit.apiKeySecret` (+79 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 328 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `dotfiles.git.enable` connect `hosts/hades.nix` to `openrouter/default.nix`, `git/opencommit.nix`?**
  _High betweenness centrality (0.036) - this node is a cross-community bridge._
- **What connects `github>UnstoppableMango/renovate-config`, `github>UnstoppableMango/renovate-config:nix`, `dotfiles.ai.claudeDesktop.package` to the rest of the system?**
  _84 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `openrouter/default.nix` be split into smaller, more focused modules?**
  _Cohesion score 0.14245014245014245 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.stylix.enable` connect `hosts/hades.nix` to `i3/default.nix`, `hyprland/default.nix`?**
  _High betweenness centrality (0.022) - this node is a cross-community bridge._
- **Should `hades.settings.json` be split into smaller, more focused modules?**
  _Cohesion score 0.05 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.openrouter.apiKeySecret` connect `openrouter/default.nix` to `i3/default.nix`?**
  _High betweenness centrality (0.014) - this node is a cross-community bridge._
- **Should `image` be split into smaller, more focused modules?**
  _Cohesion score 0.05832147937411095 - nodes in this community are weakly interconnected._