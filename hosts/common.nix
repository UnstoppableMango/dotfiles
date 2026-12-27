{ inputs }:
{
  self,
  config,
  pkgs,
  lib,
  ...
}:
{
  nixpkgs.overlays = [ self.overlays.default ];
  nixpkgs.config.allowUnfree = true;
  # BizHawk's Mono WinForms runtime has no gtk3 port; nixpkgs drops gtk2 before 27.05.
  nixpkgs.config.problems.handlers."gtk+".broken = "warn";

  # Home Manager asserts `nix.package != null` whenever `nix.settings` is set.
  nix.package = lib.mkDefault pkgs.nix;
  nix.settings = {
    extra-substituters = [ "https://unstoppablemango.cachix.org" ];
    extra-trusted-public-keys = [
      "unstoppablemango.cachix.org-1:m7uEI6X1Ov8DyFWJQX4WsRFRWFuzRW5c/Xms8ZaP74U="
    ];
  };
  # `!include` skips a missing file, where a bare `include` would fail.
  nix.extraOptions = "!include ${config.xdg.configHome}/nix/nix.conf.local";

  # design/browsers applies the Theme to Brave and Zen; Claude's Mod takes it separately.
  design.theme = {
    inherit (inputs.radeon-neon.lib.themes.radeon-neon) palette;
    backdrop = inputs.radeon-neon.packages.${pkgs.stdenv.hostPlatform.system}.backdrop;
  };
  ai.claude.mods.radeon-neon = {
    enable = lib.mkDefault true;
    inherit (config.design.theme) palette backdrop;
  };
  dotfiles.ssh.hosts = inputs.hosts.lib.addresses;
  # One pin per hostname, titled with the hostname where an app has several.
  dotfiles.zen.spaces.Cluster = lib.listToAttrs (
    lib.concatMap (
      app:
      map (host: {
        name = host;
        value = {
          title = if lib.length app.hosts > 1 then "${app.title} (${host})" else app.title;
          url = "https://${host}";
        };
      }) app.hosts
    ) (lib.importJSON "${inputs.architecture}/exports/links.json")
  );
  # Public DNS points at Cloudflare's proxy, which does not carry port 22.
  programs.ssh.settings."gitea.thecluster.io".HostName = "gitea.thecluster.lan";
}
