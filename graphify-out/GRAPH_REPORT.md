# Graph Report - dotfiles  (2026-12-27)

## Corpus Check
- 138 files · ~33,660 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 6 file(s) not represented in the graph (top: (none) 4, .lock 1, .zsh 1)

## Summary
- 607 nodes · 766 edges · 63 communities (45 shown, 18 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `4bdd8d4e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- dotfiles.git.enable
- hades.settings.json
- Forge: GitHub
- image
- home/
- dotfiles.stylix.enable
- erik/hades.nix
- palette
- hosts/container.nix
- palette
- ai/default.nix
- copilot-setup-steps
- Issue tracker: GitHub
- json.schemaDownload.trustedDomains
- creation_rules
- Domain Docs
- generic.nix
- VCS: git
- dotfiles
- triage-labels.md
- Agent skills
- hosts/AGENTS.md
- hyprland/default.nix
- erik/darter.nix
- yubikey/default.nix
- AGENTS.md
- UnstoppableMango's dotfiles
- YubiKey onboarding
- GitHub MCP token
- Hyprland session
- i3 session
- extends
- [dockercompose]
- home/default.nix
- slip/default.nix
- formatting
- i3/default.nix
- dotfiles.signal.enable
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
- Toolchains
- tz: first login on hades
- modules/

## God Nodes (most connected - your core abstractions)
1. `palette` - 17 edges
2. `palette` - 17 edges
3. `dotfiles.git.enable` - 12 edges
4. `json.schemaDownload.trustedDomains` - 10 edges
5. `dotfiles.zsh.enable` - 10 edges
6. `dotfiles.gossamer.enable` - 9 edges
7. `dotfiles.stylix.enable` - 9 edges
8. `required` - 6 edges
9. `image` - 6 edges
10. `dotfiles.gnome.enable` - 6 edges

## Surprising Connections (you probably didn't know these)
- None detected - all connections are within the same source files.

## Import Cycles
- None detected.

## Communities (63 total, 18 thin omitted)

### Community 0 - "dotfiles.git.enable"
Cohesion: 0.08
Nodes (25): renderValue, signerLine, dotfiles.git.enable, dotfiles.git.gitkraken.package, dotfiles.git.localConfig, dotfiles.git.oauth.hosts, dotfiles.git.oauth.package, dotfiles.git.openCommit.apiKeySecret (+17 more)

### Community 1 - "hades.settings.json"
Cohesion: 0.05
Nodes (39): chat.fontSize, chat.mcp.gallery.enabled, debug.internalConsoleOptions, docker.lsp.telemetry, dotnet.defaultSolution, dotnetAcquisitionExtension.enableTelemetry, editor.experimental.treeSitterTelemetry, editor.formatOnSave (+31 more)

### Community 2 - "Forge: GitHub"
Cohesion: 0.29
Nodes (6): Automation, Discovery, Forge: GitHub, Operations, Stacking, Tooling

### Community 3 - "image"
Cohesion: 0.06
Nodes (37): NEEDS, TOKEN, if, needs, permissions, runs-on, steps, jobs (+29 more)

### Community 4 - "home/"
Cohesion: 0.50
Nodes (4): Files, home/, Rules, Secrets

### Community 5 - "dotfiles.stylix.enable"
Cohesion: 0.18
Nodes (5): dotfiles.ai.claudeDesktop.enable, dotfiles.brave.enable, dotfiles.fonts.enable, dotfiles.ghostty.enable, dotfiles.stylix.enable

### Community 6 - "erik/hades.nix"
Cohesion: 0.14
Nodes (14): dotfiles.kubernetes.rosequartz.admin.certFile, dotfiles.kubernetes.rosequartz.admin.keyFile, dotfiles.kubernetes.rosequartz.caFile, dotfiles.kubernetes.rosequartz.clusterName, dotfiles.kubernetes.rosequartz.currentContext, dotfiles.kubernetes.rosequartz.enable, dotfiles.kubernetes.rosequartz.mode, dotfiles.kubernetes.rosequartz.oidc.clientId (+6 more)

### Community 7 - "palette"
Cohesion: 0.09
Nodes (21): author, name, palette, base00, base01, base02, base03, base04 (+13 more)

### Community 8 - "hosts/container.nix"
Cohesion: 0.09
Nodes (20): dotfiles.containers.enable, dotfiles.containers.podmanAutostart, dotfiles.containers.podmanSocket, dotfiles.containers.registryCAs, dotfiles.containers.sharedAuth, dotfiles.containers.tui, dotfiles.containers.userRegistryConfig, dotfiles.dotnet.enable (+12 more)

### Community 9 - "palette"
Cohesion: 0.09
Nodes (21): author, name, palette, base00, base01, base02, base03, base04 (+13 more)

### Community 10 - "ai/default.nix"
Cohesion: 0.06
Nodes (28): dotfiles.ai.claudeDesktop.package, dotfiles.ai.coderabbit.apiKeySecret, dotfiles.ai.coderabbit.autoUpdate, dotfiles.ai.coderabbit.enable, dotfiles.ai.coderabbit.package, dotfiles.ai.coderabbit.region, dotfiles.ai.ghStack.enable, dotfiles.ai.omnigent.autostart (+20 more)

### Community 11 - "copilot-setup-steps"
Cohesion: 0.11
Nodes (17): permissions, runs-on, steps, jobs, copilot-setup-steps, name, on, pull_request (+9 more)

### Community 12 - "Issue tracker: GitHub"
Cohesion: 0.29
Nodes (6): Conventions, Issue tracker: GitHub, Pull requests as a triage surface, Wayfinding operations, When a skill says "fetch the relevant ticket", When a skill says "publish to the issue tracker"

### Community 13 - "json.schemaDownload.trustedDomains"
Cohesion: 0.20
Nodes (10): json.schemaDownload.trustedDomains, https://developer.microsoft.com/json-schemas/, https://docs.renovatebot.com/, https://json-schema.org/, https://json.schemastore.org/, https://raw.githubusercontent.com/devcontainers/spec/, https://raw.githubusercontent.com/googleapis/release-please/main/schemas/config.json, https://raw.githubusercontent.com/microsoft/vscode/ (+2 more)

### Community 14 - "creation_rules"
Cohesion: 0.33
Nodes (5): creation_rules, key_groups, path_regex, age, keys

### Community 15 - "Domain Docs"
Cohesion: 0.33
Nodes (5): Before exploring, read these, Domain Docs, File structure, Flag ADR conflicts, Use the glossary's vocabulary

### Community 16 - "generic.nix"
Cohesion: 0.15
Nodes (14): dotfiles.ai.omnigent.enable, dotfiles.helix.enable, dotfiles.javascript.corepack.enable, dotfiles.javascript.enable, dotfiles.kitty.enable, dotfiles.onePassword.enable, dotfiles.python.enable, dotfiles.ssh.agent (+6 more)

### Community 17 - "VCS: git"
Cohesion: 0.50
Nodes (3): Operations, Stacking, VCS: git

### Community 20 - "Agent skills"
Cohesion: 0.18
Nodes (10): Agent skills, Architecture, Commands, Domain docs, Forge, graphify, Issue tracker, Topic docs (+2 more)

### Community 21 - "hosts/AGENTS.md"
Cohesion: 0.20
Nodes (7): Cachix, CI, CI and Cachix, common.nix, Configurations, hosts/, Rules

### Community 22 - "hyprland/default.nix"
Cohesion: 0.20
Nodes (9): bind, exec, dpms, dotfiles.hyprland.enable, dotfiles.hyprland.fileManager, dotfiles.hyprland.lock.enable, dotfiles.hyprland.menu, dotfiles.hyprland.terminal (+1 more)

### Community 23 - "erik/darter.nix"
Cohesion: 0.15
Nodes (9): dotfiles.c.enable, dotfiles.git.gitkraken.enable, dotfiles.git.signing.key, dotfiles.go.enable, dotfiles.homeManager.enable, dotfiles.neovim.enable, dotfiles.obsidian.enable, dotfiles.slip.enable (+1 more)

### Community 26 - "yubikey/default.nix"
Cohesion: 0.25
Nodes (6): downloadedAs, dotfiles.sops.enable, dotfiles.sops.keyFile, dotfiles.yubikey.availableKeys, dotfiles.yubikey.enable, dotfiles.yubikey.gui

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

### Community 42 - "home/default.nix"
Cohesion: 0.06
Nodes (12): outputs, isModule, dotfiles.emacs.enable, dotfiles.gossamer.enable, dotfiles.neovim.defaultConfig, dotfiles.ssh.hosts, dotfiles.vscodium.enable, dotfiles.yubikey.keys (+4 more)

### Community 43 - "slip/default.nix"
Cohesion: 0.40
Nodes (4): dotfiles.slip.notebook.init, dotfiles.slip.notebook.path, dotfiles.slip.package, dotfiles.slip.zk.settings

### Community 44 - "formatting"
Cohesion: 0.50
Nodes (4): command, formatting, nix.serverSettings, nil

### Community 54 - "i3/default.nix"
Cohesion: 0.10
Nodes (14): exec, line, dotfiles.bizhawk.enable, dotfiles.bizhawk.package, dotfiles.gnome.enable, dotfiles.i3.applets, dotfiles.i3.autostart, dotfiles.i3.enable (+6 more)

### Community 61 - "dotfiles.signal.enable"
Cohesion: 0.50
Nodes (3): dotfiles.signal.cli, dotfiles.signal.desktop, dotfiles.signal.enable

### Community 62 - "Architecture"
Cohesion: 0.25
Nodes (8): Architecture, Class vs instance, Flake layout, nixpkgs ownership, No category layer, No shared-identity layer, Switching and updates, Users and hosts

### Community 78 - "Shell, editors, and apps"
Cohesion: 0.33
Nodes (6): Apps, Editors, home-manager/, Shell, editors, and apps, slip/, zsh/

### Community 79 - "Desktop"
Cohesion: 0.29
Nodes (7): Desktop, gnome/, hyprland/, i3/, launch-services/, stylix/, fonts/, terminals, themes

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

### Community 86 - "Toolchains"
Cohesion: 0.50
Nodes (4): containers/, kubernetes/, tdl, Toolchains

### Community 87 - "tz: first login on hades"
Cohesion: 0.22
Nodes (7): Check, Deploy, Sign in, tz: first login on hades, Rules, users/, Users

### Community 88 - "modules/"
Cohesion: 0.50
Nodes (4): Drift signals, Module notes, modules/, Rules

## Knowledge Gaps
- **76 isolated node(s):** `github>UnstoppableMango/renovate-config`, `github>UnstoppableMango/renovate-config:nix`, `dotfiles.ai.claudeDesktop.package`, `dotfiles.ai.coderabbit.package`, `dotfiles.ai.coderabbit.apiKeySecret` (+71 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 356 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **18 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `dotfiles.git.enable` connect `dotfiles.git.enable` to `hosts/container.nix`, `generic.nix`?**
  _High betweenness centrality (0.026) - this node is a cross-community bridge._
- **What connects `github>UnstoppableMango/renovate-config`, `github>UnstoppableMango/renovate-config:nix`, `dotfiles.ai.claudeDesktop.package` to the rest of the system?**
  _76 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `dotfiles.git.enable` be split into smaller, more focused modules?**
  _Cohesion score 0.0761904761904762 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.stylix.enable` connect `dotfiles.stylix.enable` to `erik/hades.nix`, `generic.nix`, `hyprland/default.nix`, `erik/darter.nix`, `i3/default.nix`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `hades.settings.json` be split into smaller, more focused modules?**
  _Cohesion score 0.05 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.homeManager.enable` connect `erik/darter.nix` to `erik/hades.nix`, `ai/default.nix`, `generic.nix`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `image` be split into smaller, more focused modules?**
  _Cohesion score 0.05832147937411095 - nodes in this community are weakly interconnected._