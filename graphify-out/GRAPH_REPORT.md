# Graph Report - dotfiles  (2026-12-03)

## Corpus Check
- 179 files · ~49,781 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 6 file(s) not represented in the graph (top: (none) 4, .lock 1, .zsh 1)

## Summary
- 732 nodes · 1038 edges · 96 communities (62 shown, 34 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `3e504fa0`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- openrouter/default.nix
- hades.settings.json
- i3/default.nix
- context7.nix
- dotfiles.git.enable
- ssh/default.nix
- hosts/hades.nix
- dotfiles.ai.enable
- generic.nix
- Payload contracts
- github/default.nix
- modules/containers/default.nix
- How to Review
- json.schemaDownload.trustedDomains
- AGENTS.md
- How to Review
- How to Review
- How to Review
- Workflow
- How to Review
- AGENTS.md
- Agent context
- github.nix
- remote-control.nix
- Global agent instructions
- How to Review
- How to Review
- MoE Review (with Verification)
- dotfiles.zsh.enable
- theia.nix
- ai/crush.nix
- AGENTS.md
- UnstoppableMango's dotfiles
- YubiKey onboarding
- coderabbit.nix
- hosts/container.nix
- GitHub MCP token
- Hyprland session
- i3 session
- extends
- [dockercompose]
- tdd-red.agent.md
- dotfiles.gossamer.enable
- slip/default.nix
- formatting
- tdd-green.agent.md
- tdd-refactor.agent.md
- aws.nix
- flake.nix
- chrome-devtools.nix
- containers.nix
- cursor.nix
- git-mcp.nix
- go.nix
- hyprland/default.nix
- Comment Cleanup
- ai/omnigent.nix
- playwright.nix
- rust.nix
- terraform.nix
- typescript.nix
- signal/default.nix
- Architecture
- [csharp]
- [github-actions-workflow]
- gopls
- [jsonc]
- [nix]
- vs-kubernetes
- yaml.schemas
- moer/README.md
- nix-skill/SKILL.md
- tdd-orchestrator/README.md
- nix.nix
- slack.nix
- Shell, editors, and apps
- Desktop
- ssh, gnupg, onepassword, sops, yubikey, github token
- CI and Cachix
- The container image
- ai and openrouter
- git
- tz: first login on hades
- Toolchains
- hosts/
- modules/
- kubernetes.nix
- notion.nix
- dotfiles.ocaml.enable

## God Nodes (most connected - your core abstractions)
1. `dotfiles.ai.enable` - 51 edges
2. `dotfiles.git.enable` - 15 edges
3. `dotfiles.zsh.enable` - 13 edges
4. `json.schemaDownload.trustedDomains` - 10 edges
5. `dotfiles.gossamer.enable` - 9 edges
6. `dotfiles.stylix.enable` - 9 edges
7. `dotfiles.zsh.ohMyZsh.enable` - 9 edges
8. `AGENTS.md` - 9 edges
9. `dotfiles.containers.enable` - 8 edges
10. `dotfiles.kubernetes.enable` - 8 edges

## Surprising Connections (you probably didn't know these)
- `withToken` --references--> `dotfiles.github.token.file`  [EXTRACTED]
  modules/ai/github.nix → modules/github/default.nix

## Import Cycles
- None detected.

## Communities (96 total, 34 thin omitted)

### Community 0 - "openrouter/default.nix"
Cohesion: 0.06
Nodes (38): renderValue, signerLine, dotfiles.ai.crush.enable, dotfiles.git.localConfig, dotfiles.git.oauth.hosts, dotfiles.git.oauth.package, dotfiles.git.openCommit.apiKeySecret, dotfiles.git.openCommit.enable (+30 more)

### Community 1 - "hades.settings.json"
Cohesion: 0.05
Nodes (39): chat.fontSize, chat.mcp.gallery.enabled, debug.internalConsoleOptions, docker.lsp.telemetry, dotnet.defaultSolution, dotnetAcquisitionExtension.enableTelemetry, editor.experimental.treeSitterTelemetry, editor.formatOnSave (+31 more)

### Community 2 - "i3/default.nix"
Cohesion: 0.12
Nodes (11): exec, line, dotfiles.gnome.enable, dotfiles.i3.applets, dotfiles.i3.autostart, dotfiles.i3.familiarKeys, dotfiles.i3.gnome.enable, dotfiles.i3.lock.enable (+3 more)

### Community 4 - "dotfiles.git.enable"
Cohesion: 0.50
Nodes (3): dotfiles.git.enable, dotfiles.git.gitkraken.enable, dotfiles.git.gitkraken.package

### Community 5 - "ssh/default.nix"
Cohesion: 0.15
Nodes (9): downloadedAs, dotfiles.ai.mattpocock.src, dotfiles.ssh.certAuthorities, dotfiles.ssh.hostKeyAliasDomain, dotfiles.ssh.hosts, dotfiles.ssh.identityFiles, dotfiles.ssh.primaryIdentityFile, dotfiles.yubikey.availableKeys (+1 more)

### Community 6 - "hosts/hades.nix"
Cohesion: 0.12
Nodes (13): dotfiles.k9s.enable, dotfiles.kubernetes.rosequartz.admin.certFile, dotfiles.kubernetes.rosequartz.admin.keyFile, dotfiles.kubernetes.rosequartz.caFile, dotfiles.kubernetes.rosequartz.clusterName, dotfiles.kubernetes.rosequartz.currentContext, dotfiles.kubernetes.rosequartz.mode, dotfiles.kubernetes.rosequartz.oidc.clientId (+5 more)

### Community 7 - "dotfiles.ai.enable"
Cohesion: 0.09
Nodes (15): dotfiles.ai.azure.mcp.enable, dotfiles.ai.braveSearch.enable, dotfiles.ai.caveman.enable, dotfiles.ai.claudeDesktop.package, dotfiles.ai.commentCleanup.enable, dotfiles.ai.deepwiki.enable, dotfiles.ai.enable, dotfiles.ai.figma.enable (+7 more)

### Community 8 - "generic.nix"
Cohesion: 0.14
Nodes (20): dotfiles.ai.claudeDesktop.enable, dotfiles.c.enable, dotfiles.fonts.enable, dotfiles.ghostty.enable, dotfiles.git.signing.key, dotfiles.go.enable, dotfiles.helix.enable, dotfiles.homeManager.enable (+12 more)

### Community 9 - "Payload contracts"
Cohesion: 0.12
Nodes (15): Dispatch mechanism, Green — input, Green — output, Loop, Payload contracts, Red — input (orchestrator → subagent), Red — output (subagent → orchestrator), Refactor — input (+7 more)

### Community 10 - "github/default.nix"
Cohesion: 0.12
Nodes (15): withToken, dotfiles.automation.flakeUpdate.enable, dotfiles.automation.flakeUpdate.flakePath, dotfiles.automation.flakeUpdate.onCalendar, dotfiles.github.token.file, dotfiles.github.token.flakePath, dotfiles.github.token.onCalendar, dotfiles.github.token.secret (+7 more)

### Community 11 - "modules/containers/default.nix"
Cohesion: 0.25
Nodes (6): dotfiles.containers.podmanAutostart, dotfiles.containers.podmanSocket, dotfiles.containers.registryCAs, dotfiles.containers.sharedAuth, dotfiles.containers.tui, dotfiles.containers.userRegistryConfig

### Community 12 - "How to Review"
Cohesion: 0.18
Nodes (10): 1. Discover Instruction Files, 2. Extract Enforceable Rules, 3. Check the Diff Against Each Rule, 4. Verify the Rule Applies, 5. Citation Rule (MANDATORY), 6. Report, How to Review, Review Specialist: Team Policy (+2 more)

### Community 13 - "json.schemaDownload.trustedDomains"
Cohesion: 0.20
Nodes (10): json.schemaDownload.trustedDomains, https://developer.microsoft.com/json-schemas/, https://docs.renovatebot.com/, https://json-schema.org/, https://json.schemastore.org/, https://raw.githubusercontent.com/devcontainers/spec/, https://raw.githubusercontent.com/googleapis/release-please/main/schemas/config.json, https://raw.githubusercontent.com/microsoft/vscode/ (+2 more)

### Community 14 - "AGENTS.md"
Cohesion: 0.20
Nodes (9): AGENTS.md, CI and releases, Cross-repo relationships, Entry points, Finding things, Language conventions, Layout, Owners (+1 more)

### Community 15 - "How to Review"
Cohesion: 0.20
Nodes (9): 1. Identify Concurrent Access Points, 2. Trace the Lock Acquisition Sequence, 3. Enumerate Interleavings, 4. Check Cache Timing, 5. Citation Rule (MANDATORY), 6. Report, How to Review, Review Specialist: Concurrency (+1 more)

### Community 16 - "How to Review"
Cohesion: 0.20
Nodes (9): 1. Trace the Hot Path, 2. For Each Lock/Connection Acquisition, Ask:, 3. Check Early-Exit Opportunities, 4. Check Batching Opportunities, 5. Citation Rule (MANDATORY), 6. Report, How to Review, Review Specialist: Performance (+1 more)

### Community 17 - "How to Review"
Cohesion: 0.20
Nodes (9): 1. Identify Multi-Step Operations, 2. Kill Each Dependency Mid-Flight, 3. Check Error Propagation, 4. Check Migration Safety, 5. Citation Rule (MANDATORY), 6. Report, How to Review, Review Specialist: Resilience (+1 more)

### Community 18 - "Workflow"
Cohesion: 0.20
Nodes (9): 1. Get the Code, 2. Dispatch 7 Specialist Reviewers × 2 Passes Each, 3. Aggregate Claims, 4. Deduplicate, 5. Report, Inputs, Review Specialist Supervisor, Sub-Agent Context (+1 more)

### Community 19 - "How to Review"
Cohesion: 0.20
Nodes (9): 1. For Each Test, Ask "What Mutation Would This Catch?", 2. Check Mock Boundaries, 3. Check Assertion Specificity, 4. Check Coverage of New Code, 5. Citation Rule (MANDATORY), 6. Report, How to Review, Review Specialist: Test Quality (+1 more)

### Community 20 - "AGENTS.md"
Cohesion: 0.40
Nodes (4): Architecture, Commands, graphify, Topic docs

### Community 21 - "Agent context"
Cohesion: 0.22
Nodes (8): Agent context, Apply and verify, Commit, House style, Pick the right scope, The one file, What belongs, Where to put it in the file

### Community 22 - "github.nix"
Cohesion: 0.29
Nodes (4): dotfiles.ai.adhd.enable, dotfiles.ai.crush.crushrc, dotfiles.ai.mattpocock.enable, dotfiles.ai.ponytail.enable

### Community 23 - "remote-control.nix"
Cohesion: 0.22
Nodes (7): dotfiles.ai.checkoutRoot.context, dotfiles.ai.checkoutRoot.path, dotfiles.ai.remoteControl.enable, dotfiles.ai.remoteControl.name, dotfiles.ai.remoteControl.permissionMode, dotfiles.ai.remoteControl.rootDir, dotfiles.ai.remoteControl.spawn

### Community 24 - "Global agent instructions"
Cohesion: 0.29
Nodes (6): Asking questions, Code Comments, Commit and PR conventions, English style, Global agent instructions, Shell autoload issue

### Community 25 - "How to Review"
Cohesion: 0.22
Nodes (8): 1. Understand, 2. Trace Data Flow, 3. Check Contracts, 4. Citation Rule (MANDATORY), 5. Report, How to Review, Review Specialist: Correctness, Your Lens

### Community 26 - "How to Review"
Cohesion: 0.22
Nodes (8): 1. Map the Trust Boundaries, 2. Trace Auth Through Each Path, 3. Check Credential Handling, 4. Citation Rule (MANDATORY), 5. Report, How to Review, Review Specialist: Security, Your Lens

### Community 27 - "MoE Review (with Verification)"
Cohesion: 0.22
Nodes (8): Anti-Patterns (DO NOT), Inputs, MoE Review (with Verification), Principles, Step 1: Dispatch the Specialist MoE, Step 2: Verify Each Claim, Step 3: Present Results, Step 4: Wait for Human Decision

### Community 28 - "dotfiles.zsh.enable"
Cohesion: 0.29
Nodes (6): dotfiles.javascript.corepack.enable, dotfiles.javascript.enable, dotfiles.zsh.enable, dotfiles.zsh.ohMyZsh.enable, dotfiles.zsh.p10kConfig, dotfiles.zsh.prezto.enable

### Community 29 - "theia.nix"
Cohesion: 0.22
Nodes (8): dotfiles.containers.enable, dotfiles.gnupg.enable, dotfiles.gnupg.pinentry, dotfiles.kubernetes.enable, dotfiles.nix.enable, dotfiles.sops.enable, dotfiles.sops.keyFile, dotfiles.ssh.enable

### Community 30 - "ai/crush.nix"
Cohesion: 0.43
Nodes (6): command, flag, flags, pairs, quote, dotfiles.ai.crush.oauthServers

### Community 31 - "AGENTS.md"
Cohesion: 0.21
Nodes (5): graphify, Files, home/, Rules, Secrets

### Community 32 - "UnstoppableMango's dotfiles"
Cohesion: 0.25
Nodes (7): Consuming from another flake, Dendritic Pattern, Development, Home configurations, Layout, References and Links, UnstoppableMango's dotfiles

### Community 33 - "YubiKey onboarding"
Cohesion: 0.29
Nodes (6): New key, New machine, Prerequisites, Recovery, Troubleshooting, YubiKey onboarding

### Community 34 - "coderabbit.nix"
Cohesion: 0.40
Nodes (4): dotfiles.ai.coderabbit.apiKeySecret, dotfiles.ai.coderabbit.autoUpdate, dotfiles.ai.coderabbit.package, dotfiles.ai.coderabbit.region

### Community 35 - "hosts/container.nix"
Cohesion: 0.13
Nodes (20): dotfiles.ai.azure.enable, dotfiles.ai.cloudflare.enable, dotfiles.ai.coderabbit.enable, dotfiles.ai.copilot.enable, dotfiles.ai.csharp.enable, dotfiles.ai.cursor.cli.enable, dotfiles.ai.fsharp.enable, dotfiles.ai.github.ghAuth (+12 more)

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

### Community 41 - "tdd-red.agent.md"
Cohesion: 0.40
Nodes (4): Hard rules, Return format, Stub rules (when you must), What you do

### Community 42 - "dotfiles.gossamer.enable"
Cohesion: 0.12
Nodes (6): dotfiles.emacs.enable, dotfiles.gossamer.enable, dotfiles.neovim.defaultConfig, dotfiles.vscode.enable, dotfiles.vscodium.enable, dotfiles.zed.extensions

### Community 43 - "slip/default.nix"
Cohesion: 0.40
Nodes (4): dotfiles.slip.notebook.init, dotfiles.slip.notebook.path, dotfiles.slip.package, dotfiles.slip.zk.settings

### Community 44 - "formatting"
Cohesion: 0.50
Nodes (4): command, formatting, nix.serverSettings, nil

### Community 45 - "tdd-green.agent.md"
Cohesion: 0.50
Nodes (3): Hard rules, Return format, What you do

### Community 46 - "tdd-refactor.agent.md"
Cohesion: 0.50
Nodes (3): Hard rules, Return format, What you do

### Community 48 - "flake.nix"
Cohesion: 0.17
Nodes (6): outputs, isModule, dotfiles.bizhawk.enable, dotfiles.bizhawk.package, dotfiles.brave.enable, dotfiles.i3.enable

### Community 54 - "hyprland/default.nix"
Cohesion: 0.20
Nodes (9): bind, exec, dpms, dotfiles.hyprland.enable, dotfiles.hyprland.fileManager, dotfiles.hyprland.lock.enable, dotfiles.hyprland.menu, dotfiles.hyprland.terminal (+1 more)

### Community 55 - "Comment Cleanup"
Cohesion: 0.22
Nodes (8): Comment Cleanup, Docstrings, Output, Scope — read this first, The core principle, The pass — apply to every comment, in order, TODOs, Worked examples

### Community 56 - "ai/omnigent.nix"
Cohesion: 0.40
Nodes (4): dotfiles.ai.omnigent.autostart, dotfiles.ai.omnigent.caBundle, dotfiles.ai.omnigent.desktopApp, dotfiles.ai.omnigent.listenAddress

### Community 62 - "Architecture"
Cohesion: 0.29
Nodes (7): Architecture, Class vs instance, Flake layout, nixpkgs ownership, No category layer, No shared-identity layer, Switching and updates

### Community 78 - "Shell, editors, and apps"
Cohesion: 0.29
Nodes (6): Apps, Editors, home-manager/, Shell, editors, and apps, slip/, zsh/

### Community 79 - "Desktop"
Cohesion: 0.29
Nodes (6): Desktop, gnome/, hyprland/, i3/, launch-services/, stylix/, fonts/, terminals

### Community 80 - "ssh, gnupg, onepassword, sops, yubikey, github token"
Cohesion: 0.29
Nodes (7): github token, gnupg, onepassword, sops, ssh, ssh, gnupg, onepassword, sops, yubikey, github token, yubikey

### Community 81 - "CI and Cachix"
Cohesion: 0.27
Nodes (5): Cachix, CI, CI and Cachix, Dev shell, Overlays and packaging

### Community 82 - "The container image"
Cohesion: 0.40
Nodes (5): Home files at start, Left off, Non-interactive defaults, The container image, Userland and toolchains

### Community 83 - "ai and openrouter"
Cohesion: 0.40
Nodes (5): ai and openrouter, coderabbit.nix, crush.nix, modules/ai/, modules/openrouter/

### Community 84 - "git"
Cohesion: 0.40
Nodes (5): git, Local config, OAuth, opencommit, Signing

### Community 85 - "tz: first login on hades"
Cohesion: 0.40
Nodes (4): Check, Deploy, Sign in, tz: first login on hades

### Community 86 - "Toolchains"
Cohesion: 0.50
Nodes (4): containers/, kubernetes/, tdl, Toolchains

### Community 87 - "hosts/"
Cohesion: 0.50
Nodes (4): common.nix, Configurations, hosts/, Rules

### Community 88 - "modules/"
Cohesion: 0.50
Nodes (4): Drift signals, Module notes, modules/, Rules

## Knowledge Gaps
- **118 isolated node(s):** `github>UnstoppableMango/renovate-config`, `schedule:daily`, `dotfiles.ai.adhd.enable`, `dotfiles.ai.aws.mcp.enable`, `dotfiles.ai.azure.mcp.enable` (+113 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 420 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **34 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `dotfiles.ai.enable` connect `dotfiles.ai.enable` to `openrouter/default.nix`, `context7.nix`, `generic.nix`, `github/default.nix`, `github.nix`, `remote-control.nix`, `ai/crush.nix`, `coderabbit.nix`, `hosts/container.nix`, `aws.nix`, `chrome-devtools.nix`, `containers.nix`, `cursor.nix`, `git-mcp.nix`, `go.nix`, `ai/omnigent.nix`, `playwright.nix`, `rust.nix`, `terraform.nix`, `typescript.nix`, `nix.nix`, `slack.nix`, `kubernetes.nix`, `notion.nix`?**
  _High betweenness centrality (0.106) - this node is a cross-community bridge._
- **What connects `github>UnstoppableMango/renovate-config`, `schedule:daily`, `dotfiles.ai.adhd.enable` to the rest of the system?**
  _118 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `openrouter/default.nix` be split into smaller, more focused modules?**
  _Cohesion score 0.06184012066365008 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.git.enable` connect `dotfiles.git.enable` to `openrouter/default.nix`, `generic.nix`, `hosts/container.nix`, `theia.nix`?**
  _High betweenness centrality (0.030) - this node is a cross-community bridge._
- **Should `hades.settings.json` be split into smaller, more focused modules?**
  _Cohesion score 0.05 - nodes in this community are weakly interconnected._
- **Why does `dotfiles.stylix.enable` connect `generic.nix` to `i3/default.nix`, `theia.nix`, `hyprland/default.nix`?**
  _High betweenness centrality (0.020) - this node is a cross-community bridge._
- **Should `i3/default.nix` be split into smaller, more focused modules?**
  _Cohesion score 0.125 - nodes in this community are weakly interconnected._