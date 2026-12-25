# Graph Report - dotfiles  (2026-12-25)

## Corpus Check
- 142 files · ~34,011 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 6 file(s) not represented in the graph (top: (none) 4, .lock 1, .zsh 1)

## Summary
- 617 nodes · 783 edges · 65 communities (46 shown, 19 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `4069d947`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- dotfiles.git.enable
- hades.settings.json
- Forge: GitHub
- image
- home/
- brave/radeon-neon.nix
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
- ci.md
- flake.nix
- erik/darter.nix
- ai/omnigent.nix
- home-manager/default.nix
- dotfiles.sops.enable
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
- hosts/AGENTS.md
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

## Communities (65 total, 19 thin omitted)

### Community 0 - "dotfiles.git.enable"
Cohesion: 0.09
Nodes (22): renderValue, signerLine, dotfiles.git.enable, dotfiles.git.gitkraken.enable, dotfiles.git.gitkraken.package, dotfiles.git.localConfig, dotfiles.git.oauth.hosts, dotfiles.git.oauth.package (+14 more)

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

### Community 5 - "brave/radeon-neon.nix"
Cohesion: 0.16
Nodes (9): rgb, dotfiles.brave.themes.radeon-neon.enable, dotfiles.ssh.hosts, dotfiles.themes.radeon-neon.backdrop, dotfiles.themes.radeon-neon.backdropPng, dotfiles.themes.radeon-neon.palette, dotfiles.zen.enable, dotfiles.zen.extensions (+1 more)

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
Nodes (23): dotfiles.ai.claudeDesktop.enable, dotfiles.ai.claudeDesktop.package, dotfiles.ai.coderabbit.apiKeySecret, dotfiles.ai.coderabbit.autoUpdate, dotfiles.ai.coderabbit.enable, dotfiles.ai.coderabbit.package, dotfiles.ai.coderabbit.region, dotfiles.ai.ghStack.enable (+15 more)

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
Cohesion: 0.19
Nodes (11): dotfiles.javascript.corepack.enable, dotfiles.javascript.enable, dotfiles.kitty.enable, dotfiles.onePassword.enable, dotfiles.python.enable, dotfiles.ssh.agent, dotfiles.ssh.certAuthorities, dotfiles.ssh.enable (+3 more)

### Community 17 - "VCS: git"
Cohesion: 0.50
Nodes (3): Operations, Stacking, VCS: git

### Community 20 - "Agent skills"
Cohesion: 0.18
Nodes (10): Agent skills, Architecture, Commands, Domain docs, Forge, graphify, Issue tracker, Topic docs (+2 more)

### Community 21 - "ci.md"
Cohesion: 0.50
Nodes (3): Cachix, CI, CI and Cachix

### Community 22 - "flake.nix"
Cohesion: 0.13
Nodes (5): themed, outputs, isModule, dotfiles.neovim.defaultConfig, dotfiles.neovim.enable

### Community 23 - "erik/darter.nix"
Cohesion: 0.15
Nodes (8): downloadedAs, dotfiles.c.enable, dotfiles.go.enable, dotfiles.obsidian.enable, dotfiles.yubikey.availableKeys, dotfiles.yubikey.enable, dotfiles.yubikey.gui, dotfiles.yubikey.keys

### Community 24 - "ai/omnigent.nix"
Cohesion: 0.14
Nodes (10): dotfiles.ai.omnigent.autostart, dotfiles.ai.omnigent.caBundle, dotfiles.ai.omnigent.desktopApp, dotfiles.ai.omnigent.enable, dotfiles.ai.omnigent.listenAddress, dotfiles.openrouter.omnigent.default, dotfiles.openrouter.omnigent.enable, dotfiles.openrouter.omnigent.models (+2 more)

### Community 25 - "home-manager/default.nix"
Cohesion: 0.40
Nodes (4): dotfiles.homeManager.backupExtension, dotfiles.homeManager.configuration, dotfiles.homeManager.enable, dotfiles.homeManager.package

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
Cohesion: 0.12
Nodes (7): dotfiles.emacs.enable, dotfiles.gossamer.enable, dotfiles.helix.enable, dotfiles.vscode.enable, dotfiles.vscodium.enable, dotfiles.zed.enable, dotfiles.zed.extensions

### Community 43 - "slip/default.nix"
Cohesion: 0.33
Nodes (5): dotfiles.slip.enable, dotfiles.slip.notebook.init, dotfiles.slip.notebook.path, dotfiles.slip.package, dotfiles.slip.zk.settings

### Community 44 - "formatting"
Cohesion: 0.50
Nodes (4): command, formatting, nix.serverSettings, nil

### Community 54 - "i3/default.nix"
Cohesion: 0.07
Nodes (26): bind, exec, dpms, exec, line, dotfiles.bizhawk.enable, dotfiles.bizhawk.package, dotfiles.brave.enable (+18 more)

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
Nodes (7): Desktop, gnome/, hyprland/, i3/, launch-services/, stylix/, fonts/, terminals, themes/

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

### Community 87 - "hosts/AGENTS.md"
Cohesion: 0.13
Nodes (11): Check, Deploy, Sign in, tz: first login on hades, common.nix, Configurations, hosts/, Rules (+3 more)

### Community 88 - "modules/"
Cohesion: 0.50
Nodes (4): Drift signals, Module notes, modules/, Rules

## Knowledge Gaps
- **76 isolated node(s):** `github>UnstoppableMango/renovate-config`, `github>UnstoppableMango/renovate-config:nix`, `dotfiles.ai.claudeDesktop.package`, `dotfiles.ai.coderabbit.package`, `dotfiles.ai.coderabbit.apiKeySecret` (+71 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 357 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `dotfiles.git.enable` connect `dotfiles.git.enable` to `hosts/container.nix`, `generic.nix`?**
  _High betweenness centrality (0.026) - this node is a cross-community bridge._
- **What connects `github>UnstoppableMango/renovate-config`, `github>UnstoppableMango/renovate-config:nix`, `dotfiles.ai.claudeDesktop.package` to the rest of the system?**
  _76 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `dotfiles.git.enable` be split into smaller, more focused modules?**
  _Cohesion score 0.09462365591397849 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.stylix.enable` connect `i3/default.nix` to `erik/hades.nix`, `generic.nix`, `erik/darter.nix`?**
  _High betweenness centrality (0.021) - this node is a cross-community bridge._
- **Should `hades.settings.json` be split into smaller, more focused modules?**
  _Cohesion score 0.05 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.homeManager.enable` connect `home-manager/default.nix` to `erik/hades.nix`, `generic.nix`, `erik/darter.nix`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `image` be split into smaller, more focused modules?**
  _Cohesion score 0.05832147937411095 - nodes in this community are weakly interconnected._