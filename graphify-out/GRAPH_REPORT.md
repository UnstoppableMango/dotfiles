# Graph Report - dotfiles  (2026-12-13)

## Corpus Check
- 126 files · ~30,697 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 6 file(s) not represented in the graph (top: (none) 4, .lock 1, .zsh 1)

## Summary
- 454 nodes · 654 edges · 56 communities (33 shown, 23 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `30d78ff4`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- git/opencommit.nix
- hades.settings.json
- image
- openrouter/omnigent.nix
- home/
- ssh/default.nix
- rosequartz/default.nix
- graphify.md
- hosts/hades.nix
- modules/default.nix
- ai/default.nix
- json.schemaDownload.trustedDomains
- AGENTS.md
- sops/default.nix
- UnstoppableMango's dotfiles
- YubiKey onboarding
- dotfiles.rust.enable
- GitHub MCP token
- Hyprland session
- i3 session
- extends
- [dockercompose]
- home/default.nix
- slip/default.nix
- formatting
- bizhawk/default.nix
- i3/default.nix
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
- hosts/AGENTS.md
- modules/
- dotfiles.ocaml.enable

## God Nodes (most connected - your core abstractions)
1. `dotfiles.git.enable` - 15 edges
2. `dotfiles.zsh.enable` - 13 edges
3. `json.schemaDownload.trustedDomains` - 10 edges
4. `dotfiles.gossamer.enable` - 9 edges
5. `dotfiles.stylix.enable` - 9 edges
6. `dotfiles.zsh.ohMyZsh.enable` - 9 edges
7. `dotfiles.containers.enable` - 8 edges
8. `dotfiles.kubernetes.enable` - 8 edges
9. `dotfiles.ssh.enable` - 8 edges
10. `dotfiles.nix.enable` - 7 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Import Cycles
- None detected.

## Communities (56 total, 23 thin omitted)

### Community 0 - "git/opencommit.nix"
Cohesion: 0.08
Nodes (21): renderValue, signerLine, dotfiles.git.gitkraken.package, dotfiles.git.localConfig, dotfiles.git.oauth.hosts, dotfiles.git.oauth.package, dotfiles.git.openCommit.apiKeySecret, dotfiles.git.openCommit.enable (+13 more)

### Community 1 - "hades.settings.json"
Cohesion: 0.05
Nodes (39): chat.fontSize, chat.mcp.gallery.enabled, debug.internalConsoleOptions, docker.lsp.telemetry, dotnet.defaultSolution, dotnetAcquisitionExtension.enableTelemetry, editor.experimental.treeSitterTelemetry, editor.formatOnSave (+31 more)

### Community 2 - "image"
Cohesion: 0.11
Nodes (13): exec, line, dotfiles.gnome.enable, dotfiles.i3.applets, dotfiles.i3.autostart, dotfiles.i3.familiarKeys, dotfiles.i3.gnome.enable, dotfiles.i3.lock.enable (+5 more)

### Community 3 - "openrouter/omnigent.nix"
Cohesion: 0.25
Nodes (5): dotfiles.openrouter.omnigent.default, dotfiles.openrouter.omnigent.enable, dotfiles.openrouter.omnigent.models, dotfiles.openrouter.zed.enable, dotfiles.openrouter.zed.model

### Community 4 - "home/"
Cohesion: 0.50
Nodes (4): Files, home/, Rules, Secrets

### Community 5 - "ssh/default.nix"
Cohesion: 0.20
Nodes (7): dotfiles.ai.radeonNeon.enable, dotfiles.ai.radeonNeon.src, dotfiles.ssh.certAuthorities, dotfiles.ssh.hostKeyAliasDomain, dotfiles.ssh.hosts, dotfiles.ssh.identityFiles, dotfiles.ssh.primaryIdentityFile

### Community 6 - "rosequartz/default.nix"
Cohesion: 0.12
Nodes (13): dotfiles.k9s.enable, dotfiles.kubernetes.rosequartz.admin.certFile, dotfiles.kubernetes.rosequartz.admin.keyFile, dotfiles.kubernetes.rosequartz.caFile, dotfiles.kubernetes.rosequartz.clusterName, dotfiles.kubernetes.rosequartz.currentContext, dotfiles.kubernetes.rosequartz.mode, dotfiles.kubernetes.rosequartz.oidc.clientId (+5 more)

### Community 8 - "hosts/hades.nix"
Cohesion: 0.08
Nodes (43): outputs, downloadedAs, dotfiles.ai.claudeDesktop.enable, dotfiles.ai.coderabbit.enable, dotfiles.ai.omnigent.enable, dotfiles.bizhawk.enable, dotfiles.brave.enable, dotfiles.c.enable (+35 more)

### Community 10 - "ai/default.nix"
Cohesion: 0.06
Nodes (27): dotfiles.ai.claudeDesktop.package, dotfiles.ai.coderabbit.apiKeySecret, dotfiles.ai.coderabbit.autoUpdate, dotfiles.ai.coderabbit.package, dotfiles.ai.coderabbit.region, dotfiles.ai.ghStack.enable, dotfiles.ai.omnigent.autostart, dotfiles.ai.omnigent.caBundle (+19 more)

### Community 13 - "json.schemaDownload.trustedDomains"
Cohesion: 0.20
Nodes (10): json.schemaDownload.trustedDomains, https://developer.microsoft.com/json-schemas/, https://docs.renovatebot.com/, https://json-schema.org/, https://json.schemastore.org/, https://raw.githubusercontent.com/devcontainers/spec/, https://raw.githubusercontent.com/googleapis/release-please/main/schemas/config.json, https://raw.githubusercontent.com/microsoft/vscode/ (+2 more)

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
Nodes (4): extends, $schema, github>UnstoppableMango/renovate-config, schedule:daily

### Community 40 - "[dockercompose]"
Cohesion: 0.40
Nodes (5): [dockercompose], editor.autoIndent, editor.defaultFormatter, editor.insertSpaces, editor.tabSize

### Community 42 - "home/default.nix"
Cohesion: 0.07
Nodes (13): dotfiles.containers.podmanAutostart, dotfiles.containers.podmanSocket, dotfiles.containers.registryCAs, dotfiles.containers.sharedAuth, dotfiles.containers.tui, dotfiles.containers.userRegistryConfig, dotfiles.emacs.enable, dotfiles.gossamer.enable (+5 more)

### Community 43 - "slip/default.nix"
Cohesion: 0.40
Nodes (4): dotfiles.slip.notebook.init, dotfiles.slip.notebook.path, dotfiles.slip.package, dotfiles.slip.zk.settings

### Community 44 - "formatting"
Cohesion: 0.50
Nodes (4): command, formatting, nix.serverSettings, nil

### Community 54 - "i3/default.nix"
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
Cohesion: 0.40
Nodes (5): ai and openrouter, coderabbit.nix, crush.nix, modules/ai/, modules/openrouter/

### Community 84 - "git"
Cohesion: 0.40
Nodes (5): git, Local config, OAuth, opencommit, Signing

### Community 85 - "hosts/AGENTS.md"
Cohesion: 0.40
Nodes (4): Check, Deploy, Sign in, tz: first login on hades

### Community 86 - "Toolchains"
Cohesion: 0.50
Nodes (4): containers/, kubernetes/, tdl, Toolchains

### Community 87 - "hosts/AGENTS.md"
Cohesion: 0.20
Nodes (7): Cachix, CI, CI and Cachix, common.nix, Configurations, hosts/, Rules

### Community 88 - "modules/"
Cohesion: 0.50
Nodes (4): Drift signals, Module notes, modules/, Rules

## Knowledge Gaps
- **77 isolated node(s):** `dotfiles.ai.claudeDesktop.package`, `dotfiles.ai.coderabbit.package`, `dotfiles.ai.coderabbit.apiKeySecret`, `dotfiles.ai.coderabbit.region`, `dotfiles.ai.coderabbit.autoUpdate` (+72 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 248 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **23 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `dotfiles.git.enable` connect `hosts/hades.nix` to `git/opencommit.nix`?**
  _High betweenness centrality (0.052) - this node is a cross-community bridge._
- **What connects `dotfiles.ai.claudeDesktop.package`, `dotfiles.ai.coderabbit.package`, `dotfiles.ai.coderabbit.apiKeySecret` to the rest of the system?**
  _77 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `git/opencommit.nix` be split into smaller, more focused modules?**
  _Cohesion score 0.08275862068965517 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.stylix.enable` connect `hosts/hades.nix` to `image`, `i3/default.nix`?**
  _High betweenness centrality (0.034) - this node is a cross-community bridge._
- **Should `hades.settings.json` be split into smaller, more focused modules?**
  _Cohesion score 0.05 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.gossamer.enable` connect `home/default.nix` to `hosts/hades.nix`, `ai/default.nix`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `image` be split into smaller, more focused modules?**
  _Cohesion score 0.10526315789473684 - nodes in this community are weakly interconnected._