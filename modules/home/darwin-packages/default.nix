{
  pkgs,
  ...
}:

let
  cli-apps = [
    pkgs.htop
    pkgs.wget
    pkgs.curl
    pkgs.unzip
    pkgs.gzip
    pkgs.git
    pkgs.ghq # Local git repository management CLI tool
    pkgs.gh # GitHub CLI
    pkgs.antigravity-cli
    pkgs.deno # For Vim denops
    pkgs.vim-full
    pkgs.cyanrip # CD ripping tool
  ];

  browsers = [
    pkgs.google-chrome
    pkgs.brave
  ];

  communication = [
    pkgs.discord
    pkgs.slack
  ];

  productivity = [
    pkgs.obsidian
    pkgs.kitty
  ];

  media-and-games = [
    pkgs.iina
    pkgs.audacity
    # pkgs.spotify # Temporarily disabled: nixpkgs fetches SpotifyARM64.dmg from
    # web.archive.org, which answers with HTTP 429 in CI (cachix-push, macos-latest).
    pkgs.prismlauncher
  ];
in

{
  home.packages = cli-apps ++ browsers ++ communication ++ productivity ++ media-and-games;
}
