{
  pkgs,
  ...
}:

let
  cli-tools = [
    pkgs.git
    pkgs.ghq # Local git repository management CLI tool
    pkgs.gh # GitHub CLI
    pkgs.antigravity-cli
    pkgs.wget
    pkgs.curl
    pkgs.unzip
    pkgs.zip
    pkgs.gzip
    pkgs.mpc
    pkgs.htop
    pkgs.nixfmt
    pkgs.deno # For denops.vim
    pkgs.vim-full
    pkgs.wl-clipboard
    pkgs.grim # Wayland screenshot tool
    pkgs.slurp # Wayland region selector (for grim)
    pkgs.unar
    pkgs.file
    pkgs.cmus
    pkgs.cyanrip
    pkgs.xdg-utils # xdg-open and etc
    pkgs.imv # Wayland Image Viewer via Command Line interface
  ];

  browsers = [
    pkgs.brave
    pkgs.google-chrome
    pkgs.microsoft-edge
    pkgs.vivaldi
  ];

  sns = [
    pkgs.discord
    pkgs.element-desktop
    pkgs.slack
    pkgs.zulip
  ];

  desktop-apps = [
    # pkgs.anki # Temporarily disabled: the anki-26.11 build fails in CI (cachix-push,
    # ubuntu-latest) because meteorjson is not found while resolving orjson.
    pkgs.audacity
    pkgs.spotify
    pkgs.obsidian
    # pkgs.zotero
    pkgs.vlc
    pkgs.prismlauncher
    pkgs.qjackctl
    pkgs.sonata # MPD client
  ];
in

{
  home.packages = cli-tools ++ browsers ++ sns ++ desktop-apps;

  nixpkgs.config.permittedInsecurePackages = [
    "electron-39.8.10" # pkgs.zulip, and etc...
  ];
}
