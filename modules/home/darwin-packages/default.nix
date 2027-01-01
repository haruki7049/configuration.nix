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
    # pkgs.discord # 2026-09-27: launching shows "Discord is damaged and can't be
    # opened" on enmac (aarch64-darwin). `codesign --verify --deep --strict` reports
    # the bundle as valid, so this isn't a local signature corruption; it's likely
    # caused by nixpkgs' fixDistroSymlinks step during the darwin build altering the
    # bundle enough that Gatekeeper flags the stapled notarization ticket as tampered.
    # Re-signing ad-hoc (codesign --remove-signature && codesign --force --deep --sign -)
    # did not fix it. Re-enable once this is resolved upstream in nixpkgs.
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
