{
  config,
  pkgs,
  ...
}:
{
  imports = [
    ../../home
    ../../home/vscode/hades.nix
  ];

  # Clan-generated in the nixos repo and re-encrypted here.
  sops.secrets = {
    "rosequartz-admin-cert" = {
      sopsFile = ../../home/secrets/rosequartz.yaml;
      key = "admin_cert";
    };

    "rosequartz-admin-key" = {
      sopsFile = ../../home/secrets/rosequartz.yaml;
      key = "admin_key";
    };
  };

  unmango.ai = {
    enable = true;
    cursor.editor.enable = true;
  };

  ai.claude.remoteControl = {
    enable = true;
    rootDir = "${config.home.homeDirectory}/${config.dotfiles.agentSrc.path}";
  };

  dotfiles = {
    agentSrc = {
      enable = true;
      repositories = [
        "github.com/UnstoppableMango/dotfiles"
        "github.com/UnstoppableMango/hosts"
        "github.com/UnstoppableMango/nix"
        "github.com/UnstoppableMango/nixos"
        "github.com/unmango/pkgs"
        "gitea.thecluster.io/ai/skills"
        "gitea.thecluster.io/ai/workflow"
        "gitea.thecluster.io/unmango/ai"
      ];
    };

    git.gitkraken.enable = true;
    git.signing.key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIEwW6dUPKvKXXzj+gKJS7EXh6UzyLjzatrcPXa0Y2qvz erik@hades";
    homeManager.enable = true;
    slip.enable = true;
    ssh.agent = "gnome";
    yubikey.enable = true;
    yubikey.gui = true;

    c.enable = true;
    dotnet.enable = true;
    go.enable = true;
    javascript.enable = true;
    ocaml.enable = true;
    python.enable = true;

    ai = {
      claudeDesktop.enable = true;
      t3code.enable = true;
    };

    bizhawk.enable = true;
    brave.enable = true;
    zen.enable = true;
    emacs.enable = true;
    ghostty.enable = true;
    gnome.enable = true;
    helix.enable = true;
    hyprland.enable = true;
    i3.enable = true;
    kitty.enable = true;
    neovim.enable = true;
    obsidian.enable = true;
    signal.enable = true;
    stylix.enable = true;
    vscode.enable = true;
    zed.enable = true;

    # The omnigent server authenticates nothing; this relies on the LAN firewall.
    ai.omnigent.listenAddress = "0.0.0.0";

    kubernetes.rosequartz = {
      enable = true;
      currentContext = "rosequartz";
      target = ".kube/config";
      sopsTemplate = "kube-config";
      admin.certFile = config.sops.secrets."rosequartz-admin-cert".path;
      admin.keyFile = config.sops.secrets."rosequartz-admin-key".path;
    };
  };

  programs = {
    lutris.enable = true;
    tdl.enable = true;
  };

  home.packages = with pkgs; [
    jetbrains-toolbox
    gitkraken
    bitwarden-cli
    cachix
    github-desktop
    libreoffice
    seabird
    spotify
    discord
    tutanota-desktop
    slack
    claude-monitor
    xmage
    poptracker

    (wineWow64Packages.full.override {
      wineRelease = "staging";
      mingwSupport = true;
    })
    winetricks

    kdePackages.breeze
    kdePackages.breeze-icons
    paper-icon-theme
    vimix-icon-theme
    papirus-icon-theme
    gimp3
    firefox-devedition
    google-chrome
    vlc
  ];
}
